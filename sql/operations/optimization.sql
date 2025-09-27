-- Databricks notebook source
-- =============================================================================
-- Delta Lake Optimization Operations
-- =============================================================================
-- This script demonstrates Delta Lake optimization techniques
-- Author: Delta Lake Tables Project
-- Created: 2025-09-27
-- =============================================================================

USE deltalaketables;

-- COMMAND ----------

-- Check table size and file statistics before optimization
DESCRIBE DETAIL deltalaketables.sales_info;

-- COMMAND ----------

-- Basic OPTIMIZE operation
-- This compacts small files into larger ones for better query performance
OPTIMIZE deltalaketables.sales_info;

-- COMMAND ----------

-- OPTIMIZE with Z-ordering
-- Z-ordering co-locates related information in the same set of files
-- This improves the effectiveness of data skipping
OPTIMIZE deltalaketables.sales_info
ZORDER BY customer_id;

-- COMMAND ----------

-- OPTIMIZE with multiple columns for Z-ordering
-- Use multiple columns when queries frequently filter on them together
OPTIMIZE deltalaketables.sales_info
ZORDER BY (customer_id, order_date);

-- COMMAND ----------

-- Check table statistics after optimization
DESCRIBE DETAIL deltalaketables.sales_info;

-- COMMAND ----------

-- VACUUM operation (commented out for safety)
-- VACUUM removes old files that are no longer referenced by the table
-- Be careful: this operation is irreversible and affects time travel capability
-- Default retention period is 7 days

-- Check what files would be deleted (dry run)
-- VACUUM deltalaketables.sales_info DRY RUN;

-- Vacuum with custom retention period (e.g., 24 hours)
-- VACUUM deltalaketables.sales_info RETAIN 24 HOURS;

-- COMMAND ----------

-- Analyze table for query optimization
-- This updates table statistics that the query optimizer uses
ANALYZE TABLE deltalaketables.sales_info COMPUTE STATISTICS FOR ALL COLUMNS;

-- COMMAND ----------

-- Show table statistics
SHOW TBLPROPERTIES deltalaketables.sales_info;

-- COMMAND ----------

-- Advanced: Auto-optimization settings
-- These can be set at table creation or altered later
ALTER TABLE deltalaketables.sales_info 
SET TBLPROPERTIES (
  'delta.autoOptimize.optimizeWrite' = 'true',
  'delta.autoOptimize.autoCompact' = 'true'
);

-- COMMAND ----------

-- Demonstrate data skipping statistics
-- This shows how many files were skipped during query execution
SELECT COUNT(*) 
FROM deltalaketables.sales_info 
WHERE customer_id = 'C-2001';

-- COMMAND ----------

-- Check the Delta log for optimization history
DESCRIBE HISTORY deltalaketables.sales_info;
