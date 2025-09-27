-- Databricks notebook source
-- =============================================================================
-- Delta Lake Time Travel Operations
-- =============================================================================
-- This script demonstrates time travel capabilities in Delta Lake
-- Author: Delta Lake Tables Project
-- Created: 2025-09-27
-- =============================================================================

USE deltalaketables;

-- COMMAND ----------

-- Display current data
SELECT * FROM deltalaketables.sales_info;

-- COMMAND ----------

-- Check table history to understand available versions
DESCRIBE HISTORY deltalaketables.sales_info;

-- COMMAND ----------

-- Time Travel: Query data using VERSION AS OF
-- This queries the state of the table at version 3
SELECT * FROM deltalaketables.sales_info VERSION AS OF 3;

-- COMMAND ----------

-- Time Travel: Query data using TIMESTAMP AS OF
-- This queries the state of the table at a specific timestamp
SELECT * FROM deltalaketables.sales_info 
TIMESTAMP AS OF '2025-09-27T18:00:14.000+00:00';

-- COMMAND ----------

-- Compare data between different versions
-- Current version vs version 3
SELECT 
    'Current' as version_label,
    COUNT(*) as record_count,
    SUM(amount) as total_amount
FROM deltalaketables.sales_info

UNION ALL

SELECT 
    'Version 3' as version_label,
    COUNT(*) as record_count,
    SUM(amount) as total_amount
FROM deltalaketables.sales_info VERSION AS OF 3;

-- COMMAND ----------

-- Show changes between versions
-- Find records that exist in current but not in version 3
SELECT 'Added Records' as change_type, *
FROM (
    SELECT * FROM deltalaketables.sales_info
    EXCEPT
    SELECT * FROM deltalaketables.sales_info VERSION AS OF 3
);

-- COMMAND ----------

-- Find records that existed in version 3 but not in current
SELECT 'Deleted Records' as change_type, *
FROM (
    SELECT * FROM deltalaketables.sales_info VERSION AS OF 3
    EXCEPT
    SELECT * FROM deltalaketables.sales_info
);
