# Delta Lake Tables Project

A comprehensive collection of Delta Lake table operations, demonstrations, and best practices for data lakehouse implementations.

## 📋 Overview

This project demonstrates various Delta Lake operations including:
- Table creation and data insertion
- Time travel queries
- Data restoration and rollback
- Performance optimization techniques
- Delta Lake metadata exploration

## 🏗️ Project Structure

```
DeltaLakeTables/
├── README.md
├── LICENSE
├── .gitignore
├── requirements.txt
├── sql/
│   ├── setup/
│   │   └── create_tables.sql
│   ├── operations/
│   │   ├── data_manipulation.sql
│   │   ├── time_travel.sql
│   │   ├── optimization.sql
│   │   └── metadata_queries.sql
│   └── examples/
│       └── sample_data.sql
├── docs/
│   ├── setup.md
│   ├── operations.md
│   └── best_practices.md
└── config/
    └── databricks_config.json
```

## 🚀 Getting Started

### Prerequisites

- Databricks workspace or Apache Spark with Delta Lake support
- Access to a data lake storage (S3, ADLS, GCS, or DBFS)
- Basic knowledge of SQL and Delta Lake concepts

### Setup Instructions

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd DeltaLakeTables
   ```

2. **Set up your Databricks environment**
   - Import the SQL notebooks into your Databricks workspace
   - Ensure Delta Lake is enabled in your cluster configuration

3. **Run the setup scripts**
   ```sql
   -- Execute the table creation script
   %run ./sql/setup/create_tables.sql
   ```

4. **Load sample data**
   ```sql
   -- Execute the sample data script
   %run ./sql/examples/sample_data.sql
   ```

## 📊 Features

### 1. Table Creation and Management
- Database and table creation with Delta Lake format
- Schema definition for sales data
- Partitioning strategies

### 2. Data Operations
- Batch data insertion
- Update and delete operations
- Merge operations (UPSERT)

### 3. Time Travel Capabilities
- Query historical versions using VERSION AS OF
- Query historical versions using TIMESTAMP AS OF
- Version history exploration

### 4. Data Recovery
- Table restoration to previous versions
- Point-in-time recovery
- Rollback operations

### 5. Performance Optimization
- Table optimization with OPTIMIZE command
- Z-ordering for improved query performance
- Vacuum operations for storage cleanup

## 🔍 Usage Examples

### Basic Table Query
```sql
-- Query current data
SELECT * FROM deltalaketables.sales_info LIMIT 10;
```

### Time Travel Query
```sql
-- Query data from version 3
SELECT * FROM deltalaketables.sales_info VERSION AS OF 3;

-- Query data from specific timestamp
SELECT * FROM deltalaketables.sales_info 
TIMESTAMP AS OF '2025-09-27T18:00:14.000+00:00';
```

### Table Optimization
```sql
-- Optimize table
OPTIMIZE deltalaketables.sales_info;

-- Optimize with Z-ordering
OPTIMIZE deltalaketables.sales_info ZORDER BY customer_id;
```

### Data Restoration
```sql
-- Restore table to previous version
RESTORE TABLE deltalaketables.sales_info VERSION AS OF 3;
```

## 📖 Documentation

- [Setup Guide](docs/setup.md) - Detailed setup instructions
- [Operations Guide](docs/operations.md) - Comprehensive operation examples
- [Best Practices](docs/best_practices.md) - Delta Lake best practices

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🏷️ Tags

`delta-lake` `databricks` `data-lakehouse` `sql` `time-travel` `optimization` `data-engineering`

## 📞 Support

For questions and support, please open an issue in the repository.

---

**Happy Data Engineering!** 🎉
