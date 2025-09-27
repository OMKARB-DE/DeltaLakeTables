-- Databricks notebook source
CREATE DATABASE IF NOT EXISTS DeltaLakeTables;
USE deltalaketables;

-- COMMAND ----------

CREATE OR REPLACE TABLE sales_info(
    order_id        STRING,
    customer_id     STRING,
    amount          DOUBLE,
    order_date      DATE,
    category        STRING,
    payment_method  STRING,
    country         STRING
)
USING DELTA;


-- COMMAND ----------

INSERT INTO sales_info
VALUES('O-1001', 'C-2001', 250.50,  DATE('2023-01-10'), 'Electronics', 'Credit Card', 'India'),
('O-1002', 'C-2002', 499.99,  DATE('2023-01-11'), 'Clothing',   'UPI',          'USA'),
('O-1003', 'C-2003',  89.00,  DATE('2023-01-12'), 'Books',      'Net Banking',  'UK'),
('O-1004', 'C-2004', 1299.00, DATE('2023-02-01'), 'Laptop',     'Cash',         'Germany'),
('O-1005', 'C-2005',  15.75,  DATE('2023-02-05'), 'Stationery', 'Credit Card',  'India'),
('O-1006', 'C-2006',  350.20, DATE('2023-02-08'), 'Electronics','Debit Card',   'Canada');

INSERT INTO sales_info
VALUES('O-1007', 'C-2007',  720.00, DATE('2023-02-10'), 'Clothing',   'UPI',          'India'),
('O-1008', 'C-2008',  120.50, DATE('2023-02-12'), 'Books',      'Wallet',       'Australia'),
('O-1009', 'C-2009', 1800.99, DATE('2023-02-15'), 'Laptop',     'Credit Card',  'USA'),
('O-1010', 'C-2010',   45.60, DATE('2023-02-16'), 'Stationery', 'Cash',         'India'),
('O-1011', 'C-2011',  999.00, DATE('2023-02-20'), 'Electronics','Net Banking',  'UK');

INSERT INTO sales_info
VALUES('O-1012', 'C-2012',  560.40, DATE('2023-02-22'), 'Clothing',   'Credit Card',  'Germany'),
('O-1013', 'C-2013',   75.00, DATE('2023-02-25'), 'Books',      'UPI',          'India'),
('O-1014', 'C-2014', 2200.10, DATE('2023-02-28'), 'Laptop',     'Debit Card',   'Canada'),
('O-1015', 'C-2015',   33.33, DATE('2023-03-01'), 'Stationery', 'Credit Card',  'Australia');


-- COMMAND ----------

SELECT * FROM deltalaketables.sales_info LIMIT 10;

-- COMMAND ----------

DESCRIBE EXTENDED deltalaketables.sales_info;

-- COMMAND ----------

DESCRIBE DETAIL deltalaketables.sales_info;

-- COMMAND ----------

DESCRIBE HISTORY deltalaketables.sales_info;

-- COMMAND ----------

-- MAGIC
-- MAGIC %fs ls 'dbfs:/user/hive/warehouse/deltalaketables.db/sales_info'
-- MAGIC

-- COMMAND ----------

-- MAGIC %fs ls 'dbfs:/user/hive/warehouse/deltalaketables.db/sales_info/_delta_log/'