-- Databricks notebook source
SELECT * FROM deltalaketables.sales_info;

-- COMMAND ----------

DELETE FROM deltalaketables.sales_info WHERE customer_id IN("C-2001","C-2002");

-- COMMAND ----------

SELECT * FROM deltalaketables.sales_info;

-- COMMAND ----------

DESCRIBE HISTORY deltalaketables.sales_info;

-- COMMAND ----------

-- QUERY OLDER VERSION BY USING VERSION
SELECT * FROM deltalaketables.sales_info VERSION AS OF 3;

-- COMMAND ----------

-- QUERY OLDER VERSION USING TIMESTAMP
SELECT * FROM deltalaketables.sales_info TIMESTAMP AS OF '2025-09-27T18:00:14.000+00:00';

-- COMMAND ----------

DELETE FROM deltalaketables.sales_info;

-- COMMAND ----------

SELECT * FROM deltalaketables.sales_info;

-- COMMAND ----------

DESCRIBE HISTORY deltalaketables.sales_info;

-- COMMAND ----------

-- RESTORE DATA USING VERSION OR TIMESTAMP
RESTORE TABLE deltalaketables.sales_info VERSION AS  OF 3;

-- COMMAND ----------

SELECT * FROM deltalaketables.sales_info;

-- COMMAND ----------

-- OPTIMIZATION
OPTIMIZE deltalaketables.sales_info;

-- COMMAND ----------

OPTIMIZE deltalaketables.sales_info
ZORDER BY customer_id;

-- COMMAND ----------

DESCRIBE HISTORY deltalaketables.sales_info;