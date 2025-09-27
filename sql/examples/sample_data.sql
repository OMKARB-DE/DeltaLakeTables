-- Databricks notebook source
-- =============================================================================
-- Sample Data Loading Script
-- =============================================================================
-- This script loads sample sales data into the Delta Lake table
-- Author: Delta Lake Tables Project
-- Created: 2025-09-27
-- =============================================================================

USE deltalaketables;

-- COMMAND ----------

-- Insert initial batch of sales data (Batch 1)
INSERT INTO sales_info
VALUES('O-1001', 'C-2001', 250.50,  DATE('2023-01-10'), 'Electronics', 'Credit Card', 'India'),
('O-1002', 'C-2002', 499.99,  DATE('2023-01-11'), 'Clothing',   'UPI',          'USA'),
('O-1003', 'C-2003',  89.00,  DATE('2023-01-12'), 'Books',      'Net Banking',  'UK'),
('O-1004', 'C-2004', 1299.00, DATE('2023-02-01'), 'Laptop',     'Cash',         'Germany'),
('O-1005', 'C-2005',  15.75,  DATE('2023-02-05'), 'Stationery', 'Credit Card',  'India'),
('O-1006', 'C-2006',  350.20, DATE('2023-02-08'), 'Electronics','Debit Card',   'Canada');

-- COMMAND ----------

-- Insert second batch of sales data (Batch 2)
INSERT INTO sales_info
VALUES('O-1007', 'C-2007',  720.00, DATE('2023-02-10'), 'Clothing',   'UPI',          'India'),
('O-1008', 'C-2008',  120.50, DATE('2023-02-12'), 'Books',      'Wallet',       'Australia'),
('O-1009', 'C-2009', 1800.99, DATE('2023-02-15'), 'Laptop',     'Credit Card',  'USA'),
('O-1010', 'C-2010',   45.60, DATE('2023-02-16'), 'Stationery', 'Cash',         'India'),
('O-1011', 'C-2011',  999.00, DATE('2023-02-20'), 'Electronics','Net Banking',  'UK');

-- COMMAND ----------

-- Insert third batch of sales data (Batch 3)
INSERT INTO sales_info
VALUES('O-1012', 'C-2012',  560.40, DATE('2023-02-22'), 'Clothing',   'Credit Card',  'Germany'),
('O-1013', 'C-2013',   75.00, DATE('2023-02-25'), 'Books',      'UPI',          'India'),
('O-1014', 'C-2014', 2200.10, DATE('2023-02-28'), 'Laptop',     'Debit Card',   'Canada'),
('O-1015', 'C-2015',   33.33, DATE('2023-03-01'), 'Stationery', 'Credit Card',  'Australia');

-- COMMAND ----------

-- Verify data insertion
SELECT COUNT(*) as total_records FROM deltalaketables.sales_info;

-- COMMAND ----------

-- Display sample data
SELECT * FROM deltalaketables.sales_info 
ORDER BY order_date DESC 
LIMIT 10;
