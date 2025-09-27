# Operations Guide

This guide provides detailed explanations and examples of all Delta Lake operations demonstrated in this project.

## Table of Contents

1. [Basic Operations](#basic-operations)
2. [Time Travel](#time-travel)
3. [Data Manipulation](#data-manipulation)
4. [Optimization](#optimization)
5. [Restore Operations](#restore-operations)
6. [Metadata Queries](#metadata-queries)

## Basic Operations

### Creating Delta Tables

```sql
-- Create a new Delta table
CREATE OR REPLACE TABLE sales_info(
    order_id        STRING,
    customer_id     STRING,
    amount          DOUBLE,
    order_date      DATE,
    category        STRING,
    payment_method  STRING,
    country         STRING
)
USING DELTA
COMMENT 'Sales transaction data'
TBLPROPERTIES (
  'delta.autoOptimize.optimizeWrite' = 'true',
  'delta.autoOptimize.autoCompact' = 'true'
);
```

### Data Insertion

```sql
-- Insert data into Delta table
INSERT INTO sales_info VALUES
('O-1001', 'C-2001', 250.50, DATE('2023-01-10'), 'Electronics', 'Credit Card', 'India'),
('O-1002', 'C-2002', 499.99, DATE('2023-01-11'), 'Clothing', 'UPI', 'USA');
```

## Time Travel

Delta Lake's time travel feature allows you to query historical versions of your data.

### Query by Version

```sql
-- Query a specific version of the table
SELECT * FROM sales_info VERSION AS OF 3;

-- Compare current vs historical data
SELECT COUNT(*) as current_count FROM sales_info
UNION ALL
SELECT COUNT(*) as version_3_count FROM sales_info VERSION AS OF 3;
```

### Query by Timestamp

```sql
-- Query data as it existed at a specific time
SELECT * FROM sales_info 
TIMESTAMP AS OF '2025-09-27T18:00:14.000+00:00';
```

### View Table History

```sql
-- See all operations performed on the table
DESCRIBE HISTORY sales_info;
```

## Data Manipulation

### UPDATE Operations

```sql
-- Update specific records
UPDATE sales_info 
SET payment_method = 'Digital Wallet'
WHERE payment_method = 'UPI';
```

### DELETE Operations

```sql
-- Delete specific records
DELETE FROM sales_info 
WHERE customer_id IN('C-2001','C-2002');

-- Conditional delete with complex criteria
DELETE FROM sales_info 
WHERE category = 'Stationery' 
  AND amount < 50 
  AND country IN ('India', 'Australia');
```

### MERGE (UPSERT) Operations

```sql
-- Create source data
CREATE OR REPLACE TEMPORARY VIEW sales_updates AS
SELECT * FROM VALUES
('O-1001', 'C-2001', 275.50, DATE('2023-01-10'), 'Electronics', 'Credit Card', 'India'),
('O-1016', 'C-2016', 450.00, DATE('2023-03-05'), 'Home & Garden', 'Credit Card', 'France')
AS t(order_id, customer_id, amount, order_date, category, payment_method, country);

-- Perform MERGE operation
MERGE INTO sales_info AS target
USING sales_updates AS source
ON target.order_id = source.order_id
WHEN MATCHED THEN 
    UPDATE SET 
        amount = source.amount,
        category = source.category,
        payment_method = source.payment_method
WHEN NOT MATCHED THEN 
    INSERT (order_id, customer_id, amount, order_date, category, payment_method, country)
    VALUES (source.order_id, source.customer_id, source.amount, source.order_date, source.category, source.payment_method, source.country);
```

## Optimization

### Basic Optimization

```sql
-- Compact small files into larger ones
OPTIMIZE sales_info;
```

### Z-Order Optimization

```sql
-- Optimize with Z-ordering for better query performance
OPTIMIZE sales_info ZORDER BY customer_id;

-- Multi-column Z-ordering
OPTIMIZE sales_info ZORDER BY (customer_id, order_date);
```

### VACUUM Operations

```sql
-- Remove old files (use carefully!)
-- Dry run to see what would be deleted
VACUUM sales_info DRY RUN;

-- Actually remove old files with custom retention
VACUUM sales_info RETAIN 24 HOURS;
```

### Auto-Optimization Settings

```sql
-- Enable auto-optimization
ALTER TABLE sales_info SET TBLPROPERTIES (
  'delta.autoOptimize.optimizeWrite' = 'true',
  'delta.autoOptimize.autoCompact' = 'true'
);
```

## Restore Operations

### Restore by Version

```sql
-- Restore table to a specific version
RESTORE TABLE sales_info VERSION AS OF 3;
```

### Restore by Timestamp

```sql
-- Restore table to a specific point in time
RESTORE TABLE sales_info 
TIMESTAMP AS OF '2025-09-27T18:00:14.000+00:00';
```

### Backup and Restore Pattern

```sql
-- Create a backup before risky operations
CREATE TABLE sales_info_backup
DEEP CLONE sales_info;

-- Perform risky operation
DELETE FROM sales_info;

-- Restore if needed
RESTORE TABLE sales_info VERSION AS OF 4;

-- Clean up backup
DROP TABLE sales_info_backup;
```

## Metadata Queries

### Table Information

```sql
-- Basic table description
DESCRIBE EXTENDED sales_info;

-- Detailed table information
DESCRIBE DETAIL sales_info;

-- Table properties
SHOW TBLPROPERTIES sales_info;
```

### Schema Information

```sql
-- Column information
SHOW COLUMNS IN sales_info;

-- Information schema queries
SELECT 
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns 
WHERE table_schema = 'deltalaketables'
  AND table_name = 'sales_info';
```

### File System Queries

```sql
-- List table files (Databricks)
%fs ls 'dbfs:/user/hive/warehouse/deltalaketables.db/sales_info'

-- List Delta log files
%fs ls 'dbfs:/user/hive/warehouse/deltalaketables.db/sales_info/_delta_log/'
```

## Advanced Operations

### Clone Operations

```sql
-- Shallow clone (metadata only)
CREATE TABLE sales_info_clone
SHALLOW CLONE sales_info;

-- Deep clone (data + metadata)
CREATE TABLE sales_info_backup
DEEP CLONE sales_info;
```

### Constraints

```sql
-- Add check constraints
ALTER TABLE sales_info 
ADD CONSTRAINT valid_amount CHECK (amount > 0);

-- View constraints
DESCRIBE CONSTRAINT sales_info;
```

### Partitioning

```sql
-- Create partitioned table
CREATE TABLE sales_partitioned(
    order_id STRING,
    customer_id STRING,
    amount DOUBLE,
    order_date DATE,
    category STRING,
    payment_method STRING,
    country STRING
)
USING DELTA
PARTITIONED BY (country);
```

## Performance Tips

1. **Use Z-ordering** on frequently filtered columns
2. **Partition large tables** by commonly filtered columns
3. **Enable auto-optimization** for write-heavy workloads
4. **Use ANALYZE TABLE** to update statistics
5. **Monitor file sizes** and optimize when files are too small
6. **Use time travel wisely** - it has performance implications

## Monitoring and Troubleshooting

### Performance Monitoring

```sql
-- Check table statistics
ANALYZE TABLE sales_info COMPUTE STATISTICS FOR ALL COLUMNS;

-- View execution plans
EXPLAIN SELECT * FROM sales_info WHERE customer_id = 'C-2001';
```

### Troubleshooting Common Issues

1. **Slow queries**: Check if optimization is needed
2. **Large number of small files**: Run OPTIMIZE
3. **High storage costs**: Consider VACUUM operations
4. **Concurrent write conflicts**: Implement retry logic
5. **Schema evolution issues**: Use proper merge schemas

## Best Practices

- Always test restore operations before production use
- Monitor table history size and vacuum when appropriate  
- Use meaningful commit messages for operations
- Implement proper error handling for all operations
- Document schema changes and migration procedures
