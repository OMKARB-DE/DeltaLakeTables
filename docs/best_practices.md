# Delta Lake Best Practices

This document outlines best practices for working with Delta Lake tables based on real-world experience and community recommendations.

## Table Design

### Schema Design

1. **Choose appropriate data types**
   - Use `BIGINT` instead of `STRING` for numeric IDs
   - Use `TIMESTAMP` for precise time data
   - Consider `DECIMAL` for financial data requiring precision

2. **Partitioning Strategy**
   ```sql
   -- Good: Partition by frequently filtered columns with reasonable cardinality
   CREATE TABLE sales_partitioned(...)
   USING DELTA
   PARTITIONED BY (country, date(order_date));
   
   -- Avoid: Too many partitions or high-cardinality columns
   -- PARTITIONED BY (customer_id) -- Bad: too many partitions
   ```

3. **Column Ordering**
   - Place frequently filtered columns first
   - Group related columns together
   - Consider Z-ordering for multi-column filters

### Table Properties

```sql
-- Recommended table properties
CREATE TABLE my_table(...)
USING DELTA
TBLPROPERTIES (
  'delta.autoOptimize.optimizeWrite' = 'true',
  'delta.autoOptimize.autoCompact' = 'true',
  'delta.enableChangeDataFeed' = 'true',
  'delta.deletedFileRetentionDuration' = 'interval 7 days',
  'delta.logRetentionDuration' = 'interval 30 days'
);
```

## Data Operations

### Batch Size Optimization

1. **Insert Operations**
   ```sql
   -- Good: Reasonable batch sizes (1k-100k records)
   INSERT INTO table VALUES (...); -- 10,000 records
   
   -- Avoid: Too small or too large batches
   -- INSERT INTO table VALUES (...); -- 1 record (inefficient)
   -- INSERT INTO table VALUES (...); -- 10M records (memory issues)
   ```

2. **Use appropriate file formats**
   - Parquet is the default and usually best choice
   - Consider compression (snappy, gzip, lz4)

### MERGE Operations

```sql
-- Best practice MERGE pattern
MERGE INTO target_table AS t
USING source_table AS s
ON t.id = s.id
WHEN MATCHED AND s.updated_at > t.updated_at THEN
  UPDATE SET *
WHEN NOT MATCHED THEN
  INSERT *;
```

### Handling Schema Evolution

```sql
-- Enable schema evolution
SET spark.databricks.delta.schema.autoMerge.enabled = true;

-- Or specify in merge
MERGE INTO target_table AS t
USING source_table AS s
ON t.id = s.id
WHEN MATCHED THEN UPDATE SET *
WHEN NOT MATCHED THEN INSERT *
OPTIONS (mergeSchema = "true");
```

## Performance Optimization

### Z-Ordering Strategy

1. **Choose Z-order columns wisely**
   ```sql
   -- Good: Columns used in WHERE clauses together
   OPTIMIZE table_name ZORDER BY (customer_id, order_date);
   
   -- Good: Single high-cardinality column
   OPTIMIZE table_name ZORDER BY customer_id;
   
   -- Avoid: Too many columns or low-cardinality columns
   -- OPTIMIZE table_name ZORDER BY (col1, col2, col3, col4); -- Too many
   ```

2. **Re-order frequency**
   - Z-order after significant data changes
   - Monitor query performance to determine frequency
   - Consider automatic triggers for large tables

### File Size Management

```sql
-- Monitor file sizes
DESCRIBE DETAIL table_name;

-- Optimize when files are too small (<100MB) or too many
OPTIMIZE table_name;

-- Check optimization impact
DESCRIBE HISTORY table_name LIMIT 5;
```

### Vacuum Operations

```sql
-- Safe vacuum with adequate retention
VACUUM table_name RETAIN 168 HOURS; -- 7 days

-- Check vacuum impact first
VACUUM table_name DRY RUN;

-- Schedule regular vacuum operations
-- But not too frequently (daily or weekly is usually sufficient)
```

## Time Travel and Versioning

### Retention Policies

```sql
-- Set appropriate retention based on requirements
ALTER TABLE table_name SET TBLPROPERTIES (
  'delta.deletedFileRetentionDuration' = 'interval 30 days',
  'delta.logRetentionDuration' = 'interval 90 days'
);
```

### Time Travel Best Practices

1. **Use version numbers for reproducibility**
   ```sql
   -- Good: Specific version
   SELECT * FROM table_name VERSION AS OF 42;
   
   -- Good: Recent timestamp
   SELECT * FROM table_name TIMESTAMP AS OF '2023-12-01 10:00:00';
   ```

2. **Performance considerations**
   - Time travel queries can be slower
   - Cache frequently accessed historical versions
   - Consider creating snapshots for important versions

### Restore Operations

```sql
-- Always check what you're restoring to
DESCRIBE HISTORY table_name;

-- Create backup before restore
CREATE TABLE table_backup DEEP CLONE table_name;

-- Restore to specific version
RESTORE TABLE table_name VERSION AS OF 10;

-- Verify restore success
DESCRIBE HISTORY table_name LIMIT 3;
```

## Monitoring and Maintenance

### Regular Health Checks

```sql
-- 1. Check table statistics
ANALYZE TABLE table_name COMPUTE STATISTICS FOR ALL COLUMNS;

-- 2. Monitor file count and sizes
DESCRIBE DETAIL table_name;

-- 3. Review table history
DESCRIBE HISTORY table_name LIMIT 10;

-- 4. Check for optimization opportunities
SHOW TBLPROPERTIES table_name;
```

### Performance Monitoring

1. **Query Performance**
   ```sql
   -- Use EXPLAIN to understand query plans
   EXPLAIN SELECT * FROM table_name WHERE customer_id = '12345';
   
   -- Monitor data skipping effectiveness
   SELECT COUNT(*) FROM table_name WHERE customer_id = '12345';
   ```

2. **Storage Monitoring**
   - Track table size growth
   - Monitor partition distribution
   - Watch for small file accumulation

### Automated Maintenance

```python
# Example maintenance workflow
def maintain_delta_table(table_name):
    # 1. Optimize if needed
    spark.sql(f"OPTIMIZE {table_name}")
    
    # 2. Update statistics
    spark.sql(f"ANALYZE TABLE {table_name} COMPUTE STATISTICS FOR ALL COLUMNS")
    
    # 3. Vacuum old files (weekly)
    spark.sql(f"VACUUM {table_name} RETAIN 168 HOURS")
```

## Security and Access Control

### Column-Level Security

```sql
-- Use column masks for sensitive data
CREATE TABLE secure_sales(
  order_id STRING,
  customer_id STRING MASK hash,
  amount DOUBLE,
  ...
) USING DELTA;
```

### Row-Level Security

```sql
-- Use row filters for multi-tenant data
CREATE TABLE tenant_data(...) USING DELTA
ROW FILTER region = current_user_region();
```

## Error Handling and Recovery

### Common Issues and Solutions

1. **Concurrent Write Conflicts**
   ```python
   # Implement retry logic
   import time
   
   def safe_write(df, table_name, max_retries=3):
       for attempt in range(max_retries):
           try:
               df.write.format("delta").mode("append").saveAsTable(table_name)
               break
           except Exception as e:
               if "ConcurrentTransactionException" in str(e) and attempt < max_retries - 1:
                   time.sleep(2 ** attempt)  # Exponential backoff
                   continue
               raise
   ```

2. **Schema Evolution Conflicts**
   ```sql
   -- Handle schema changes gracefully
   SET spark.databricks.delta.schema.autoMerge.enabled = true;
   SET spark.databricks.delta.schema.autoMerge.enabledInStreamingWrites = true;
   ```

### Data Recovery

```sql
-- Recovery workflow
-- 1. Identify the issue
DESCRIBE HISTORY table_name;

-- 2. Find the last good version
SELECT COUNT(*) FROM table_name VERSION AS OF 5;

-- 3. Create backup of current state
CREATE TABLE recovery_backup DEEP CLONE table_name;

-- 4. Restore to last good version
RESTORE TABLE table_name VERSION AS OF 5;

-- 5. Verify recovery
DESCRIBE HISTORY table_name LIMIT 5;
```

## Development Workflow

### Environment Management

1. **Development → Staging → Production**
   - Use consistent table structures across environments
   - Automate schema migrations
   - Test time travel and restore procedures

2. **CI/CD Integration**
   ```python
   # Example testing pattern
   def test_delta_operations():
       # Create test table
       spark.sql("CREATE TABLE test_table(...) USING DELTA")
       
       # Test operations
       spark.sql("INSERT INTO test_table VALUES (...)")
       assert spark.sql("SELECT COUNT(*) FROM test_table").collect()[0][0] > 0
       
       # Test time travel
       spark.sql("DELETE FROM test_table WHERE id = 1")
       spark.sql("RESTORE TABLE test_table VERSION AS OF 0")
       
       # Cleanup
       spark.sql("DROP TABLE test_table")
   ```

### Documentation

1. **Document schema changes**
2. **Maintain operation runbooks**  
3. **Document recovery procedures**
4. **Keep performance baselines**

## Anti-Patterns to Avoid

### ❌ Don't Do This

1. **Frequent small writes**
   ```sql
   -- Bad: Writing one record at a time
   FOR EACH row IN source:
       INSERT INTO target VALUES (row);
   ```

2. **Over-partitioning**
   ```sql
   -- Bad: Creating too many small partitions
   PARTITIONED BY (customer_id, order_id, timestamp);
   ```

3. **Ignoring file sizes**
   - Not monitoring small file accumulation
   - Not optimizing regularly

4. **Vacuum too aggressively**
   ```sql
   -- Bad: Removing ability for time travel
   VACUUM table_name RETAIN 0 HOURS;
   ```

### ✅ Do This Instead

1. **Batch operations**
   ```sql
   -- Good: Batch multiple records
   INSERT INTO target 
   SELECT * FROM source_batch WHERE batch_id = current_batch;
   ```

2. **Reasonable partitioning**
   ```sql
   -- Good: Reasonable partition count
   PARTITIONED BY (year, month);
   ```

3. **Regular maintenance**
   - Monitor and optimize regularly
   - Maintain proper retention periods
   - Document operational procedures

This best practices guide should be regularly updated based on your team's experience and evolving Delta Lake features.
