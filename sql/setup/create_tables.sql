-- Databricks notebook source
-- =============================================================================
-- Delta Lake Tables Setup Script
-- =============================================================================
-- This script creates the database and table structure for the Delta Lake demo
-- Author: Delta Lake Tables Project
-- Created: 2025-09-27
-- =============================================================================

-- Create the database if it doesn't exist
CREATE DATABASE IF NOT EXISTS DeltaLakeTables;
USE deltalaketables;

-- COMMAND ----------

-- Create the main sales information table using Delta Lake format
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
COMMENT 'Sales transaction data stored in Delta Lake format'
TBLPROPERTIES (
  'delta.autoOptimize.optimizeWrite' = 'true',
  'delta.autoOptimize.autoCompact' = 'true'
);

-- COMMAND ----------

-- Display table information
DESCRIBE EXTENDED deltalaketables.sales_info;
