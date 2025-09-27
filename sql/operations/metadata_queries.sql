-- Databricks notebook source
-- =============================================================================
-- Delta Lake Metadata Queries
-- =============================================================================
-- This script demonstrates how to query Delta Lake metadata and system information
-- Author: Delta Lake Tables Project
-- Created: 2025-09-27
-- =============================================================================

USE deltalaketables;

-- COMMAND ----------

-- Basic table information
SELECT * FROM deltalaketables.sales_info LIMIT 10;

-- COMMAND ----------

-- Extended table description with metadata
DESCRIBE EXTENDED deltalaketables.sales_info;

-- COMMAND ----------

-- Detailed table information including file statistics
DESCRIBE DETAIL deltalaketables.sales_info;

-- COMMAND ----------

-- Table history showing all operations performed
DESCRIBE HISTORY deltalaketables.sales_info;

-- COMMAND ----------

-- File system exploration (Databricks specific)
-- MAGIC %fs ls 'dbfs:/user/hive/warehouse/deltalaketables.db/sales_info'

-- COMMAND ----------

-- Delta log exploration (Databricks specific)
-- MAGIC %fs ls 'dbfs:/user/hive/warehouse/deltalaketables.db/sales_info/_delta_log/'

-- COMMAND ----------

-- Show table properties
SHOW TBLPROPERTIES deltalaketables.sales_info;

-- COMMAND ----------

-- Show partitions (if table is partitioned)
SHOW PARTITIONS deltalaketables.sales_info;

-- COMMAND ----------

-- Column statistics
SHOW COLUMNS IN deltalaketables.sales_info;

-- COMMAND ----------

-- Table constraints (if any)
-- Delta Lake supports check constraints, null constraints, etc.
DESCRIBE CONSTRAINT deltalaketables.sales_info;

-- COMMAND ----------

-- Database-level information
SHOW TABLES IN deltalaketables;

-- COMMAND ----------

-- Show all databases
SHOW DATABASES;

-- COMMAND ----------

-- Advanced metadata queries using information schema
SELECT 
    table_catalog,
    table_schema,
    table_name,
    table_type
FROM information_schema.tables 
WHERE table_schema = 'deltalaketables';

-- COMMAND ----------

-- Column information from information schema
SELECT 
    table_name,
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns 
WHERE table_schema = 'deltalaketables'
ORDER BY table_name, ordinal_position;

-- COMMAND ----------

-- Query performance metrics (if available)
-- This shows how many files were scanned vs skipped
SELECT 
    'sales_info' as table_name,
    COUNT(*) as record_count,
    COUNT(DISTINCT category) as unique_categories,
    MIN(order_date) as earliest_date,
    MAX(order_date) as latest_date,
    SUM(amount) as total_sales
FROM deltalaketables.sales_info;
