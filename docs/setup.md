# Setup Guide

This guide will help you set up the Delta Lake Tables project in your environment.

## Prerequisites

### Required
- Databricks workspace (Community Edition or paid version)
- Basic knowledge of SQL and Delta Lake concepts
- Git for version control

### Optional (for local development)
- Python 3.8 or higher
- Apache Spark 3.4+ with Delta Lake support
- Java 8 or 11

## Databricks Setup

### 1. Create a Databricks Workspace

If you don't have a Databricks workspace:
1. Go to [databricks.com](https://databricks.com)
2. Sign up for a Community Edition account (free) or contact your organization's admin
3. Create a new workspace

### 2. Create a Cluster

1. In your Databricks workspace, go to **Compute** → **Create Cluster**
2. Configure the cluster with these recommended settings:
   - **Runtime Version**: `13.3 LTS (includes Apache Spark 3.4.1, Scala 2.12)`
   - **Node Type**: `i3.xlarge` (or smallest available in Community Edition)
   - **Workers**: 2 (or 0 for single-node in Community Edition)
   - **Auto Termination**: 60 minutes

### 3. Enable Delta Lake Features

Add these Spark configurations to your cluster:
```
spark.sql.adaptive.enabled true
spark.sql.adaptive.coalescePartitions.enabled true
spark.databricks.delta.optimizeWrite.enabled true
spark.databricks.delta.autoCompact.enabled true
```

### 4. Install Libraries (if needed)

For older Databricks runtimes, you might need to install Delta Lake:
1. Go to your cluster → **Libraries** tab
2. Click **Install New**
3. Select **PyPI** and install: `delta-spark`

## Project Setup

### 1. Clone the Repository

```bash
git clone <your-repository-url>
cd DeltaLakeTables
```

### 2. Import SQL Scripts to Databricks

#### Option A: Manual Upload
1. In Databricks, go to **Workspace**
2. Create a new folder for your project
3. Upload the SQL files from the `sql/` directory

#### Option B: Using Databricks CLI
1. Install Databricks CLI:
   ```bash
   pip install databricks-cli
   ```

2. Configure authentication:
   ```bash
   databricks configure --token
   ```

3. Upload the project:
   ```bash
   databricks workspace import_dir sql/ /Workspace/Users/<your-email>/DeltaLakeTables/
   ```

### 3. Run Setup Scripts

1. Open `sql/setup/create_tables.sql` in Databricks
2. Attach it to your running cluster
3. Run all commands to create the database and tables

### 4. Load Sample Data

1. Open `sql/examples/sample_data.sql`
2. Run the script to load sample data
3. Verify the data was loaded successfully

## Local Development Setup (Optional)

### 1. Python Environment

```bash
# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt
```

### 2. Configure Spark for Local Development

```python
from pyspark.sql import SparkSession
from delta import configure_spark_with_delta_pip

builder = SparkSession.builder \
    .appName("DeltaLakeLocal") \
    .config("spark.sql.extensions", "io.delta.sql.DeltaSparkSessionExtension") \
    .config("spark.sql.catalog.spark_catalog", "org.apache.spark.sql.delta.catalog.DeltaCatalog")

spark = configure_spark_with_delta_pip(builder).getOrCreate()
```

## Configuration

### Environment Variables

Create a `.env` file in the project root:
```env
DATABRICKS_HOST=https://your-workspace.cloud.databricks.com
DATABRICKS_TOKEN=your-access-token
SPARK_HOME=/path/to/spark
```

### Database Configuration

Update `config/databricks_config.json` with your specific settings:
- Workspace URL
- Cluster configuration
- Storage locations

## Verification

Run this SQL to verify everything is working:

```sql
USE deltalaketables;
SELECT COUNT(*) FROM sales_info;
DESCRIBE HISTORY sales_info;
```

You should see:
- A count of records in the sales_info table
- History showing table creation and data insertion operations

## Troubleshooting

### Common Issues

1. **Permission Denied**: Ensure you have proper permissions in your Databricks workspace
2. **Cluster Not Started**: Make sure your cluster is running before executing SQL
3. **Delta Lake Not Available**: Verify your runtime version includes Delta Lake
4. **Import Errors**: Check that all SQL files were uploaded correctly

### Getting Help

- Check the [Databricks Documentation](https://docs.databricks.com/)
- Review [Delta Lake Documentation](https://docs.delta.io/)
- Open an issue in this repository

## Next Steps

Once setup is complete:
1. Explore the SQL scripts in the `sql/operations/` directory
2. Try the time travel and optimization examples
3. Experiment with your own data and queries
4. Review the best practices in `docs/best_practices.md`
