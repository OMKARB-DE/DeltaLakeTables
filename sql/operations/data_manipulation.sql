-- Databricks notebook source
-- =============================================================================
-- Delta Lake Data Manipulation Operations
-- =============================================================================
-- This script demonstrates various data manipulation operations
-- Author: Delta Lake Tables Project
-- Created: 2025-09-27
-- =============================================================================

USE deltalaketables;

-- COMMAND ----------

-- DELETE operations demonstration
-- Delete specific customer records
DELETE FROM deltalaketables.sales_info 
WHERE customer_id IN('C-2001','C-2002');

-- COMMAND ----------

-- Verify deletion
SELECT * FROM deltalaketables.sales_info 
WHERE customer_id IN('C-2001','C-2002');

-- COMMAND ----------

-- UPDATE operations demonstration
-- Update payment method for all UPI transactions
UPDATE deltalaketables.sales_info 
SET payment_method = 'Digital Wallet'
WHERE payment_method = 'UPI';

-- COMMAND ----------

-- Verify update
SELECT DISTINCT payment_method 
FROM deltalaketables.sales_info;

-- COMMAND ----------

-- MERGE operations (UPSERT) demonstration
-- Create a temporary view with new and updated data
CREATE OR REPLACE TEMPORARY VIEW sales_updates AS
SELECT * FROM VALUES
('O-1001', 'C-2001', 275.50, DATE('2023-01-10'), 'Electronics', 'Credit Card', 'India'),  -- Updated amount
('O-1016', 'C-2016', 450.00, DATE('2023-03-05'), 'Home & Garden', 'Credit Card', 'France'), -- New record
('O-1017', 'C-2017', 120.75, DATE('2023-03-06'), 'Sports', 'PayPal', 'Spain')            -- New record
AS t(order_id, customer_id, amount, order_date, category, payment_method, country);

-- COMMAND ----------

-- Perform MERGE operation
MERGE INTO deltalaketables.sales_info AS target
USING sales_updates AS source
ON target.order_id = source.order_id
WHEN MATCHED THEN 
    UPDATE SET 
        amount = source.amount,
        category = source.category,
        payment_method = source.payment_method,
        country = source.country
WHEN NOT MATCHED THEN 
    INSERT (order_id, customer_id, amount, order_date, category, payment_method, country)
    VALUES (source.order_id, source.customer_id, source.amount, source.order_date, source.category, source.payment_method, source.country);

-- COMMAND ----------

-- Verify MERGE results
SELECT * FROM deltalaketables.sales_info 
WHERE order_id IN ('O-1001', 'O-1016', 'O-1017')
ORDER BY order_id;

-- COMMAND ----------

-- Conditional DELETE with complex WHERE clause
-- Delete all low-value stationery orders from specific countries
DELETE FROM deltalaketables.sales_info 
WHERE category = 'Stationery' 
  AND amount < 50 
  AND country IN ('India', 'Australia');

-- COMMAND ----------

-- Bulk DELETE demonstration (commented out for safety)
-- Uncomment the line below to delete all records (for testing restore operations)
-- DELETE FROM deltalaketables.sales_info;

-- COMMAND ----------

-- Display current state after all operations
SELECT 
    category,
    COUNT(*) as record_count,
    AVG(amount) as avg_amount,
    SUM(amount) as total_amount
FROM deltalaketables.sales_info
GROUP BY category
ORDER BY total_amount DESC;
