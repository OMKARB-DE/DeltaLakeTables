-- Databricks notebook source
-- =============================================================================
-- Delta Lake Restore Operations
-- =============================================================================
-- This script demonstrates data restoration capabilities
-- Author: Delta Lake Tables Project
-- Created: 2025-09-27
-- =============================================================================

USE deltalaketables;

-- COMMAND ----------

-- Check current table state
SELECT COUNT(*) as current_record_count FROM deltalaketables.sales_info;

-- COMMAND ----------

-- View table history to identify restore points
DESCRIBE HISTORY deltalaketables.sales_info;

-- COMMAND ----------

-- RESTORE using version number
-- This restores the table to a specific version
RESTORE TABLE deltalaketables.sales_info VERSION AS OF 3;

-- COMMAND ----------

-- Verify restoration by version
SELECT COUNT(*) as restored_record_count FROM deltalaketables.sales_info;

-- COMMAND ----------

-- RESTORE using timestamp
-- This restores the table to a specific point in time
RESTORE TABLE deltalaketables.sales_info 
TIMESTAMP AS OF '2025-09-27T18:00:14.000+00:00';

-- COMMAND ----------

-- Verify restoration by timestamp
SELECT * FROM deltalaketables.sales_info ORDER BY order_date LIMIT 10;

-- COMMAND ----------

-- Advanced: Conditional restore simulation
-- Create a backup before making risky changes
CREATE TABLE deltalaketables.sales_info_backup
DEEP CLONE deltalaketables.sales_info;

-- COMMAND ----------

-- Perform a risky operation (bulk delete)
DELETE FROM deltalaketables.sales_info;

-- COMMAND ----------

-- Verify the delete operation
SELECT COUNT(*) as after_delete_count FROM deltalaketables.sales_info;

-- COMMAND ----------

-- Emergency restore from the most recent version before delete
-- Find the version number from DESCRIBE HISTORY first
DESCRIBE HISTORY deltalaketables.sales_info;

-- COMMAND ----------

-- Restore to the version before the bulk delete
-- (Replace '4' with the actual version number from history)
RESTORE TABLE deltalaketables.sales_info VERSION AS OF 4;

-- COMMAND ----------

-- Verify successful restoration
SELECT COUNT(*) as restored_count FROM deltalaketables.sales_info;

-- COMMAND ----------

-- Compare with backup table to ensure data integrity
SELECT 
    'Main Table' as source,
    COUNT(*) as record_count,
    SUM(amount) as total_amount
FROM deltalaketables.sales_info

UNION ALL

SELECT 
    'Backup Table' as source,
    COUNT(*) as record_count,
    SUM(amount) as total_amount
FROM deltalaketables.sales_info_backup;

-- COMMAND ----------

-- Clean up backup table (optional)
-- DROP TABLE IF EXISTS deltalaketables.sales_info_backup;

-- COMMAND ----------

-- Final verification: Check updated history
DESCRIBE HISTORY deltalaketables.sales_info;
