# SQL Data Warehouse

Building a modern SQL Server data warehouse, including ETL processes, data modeling, and analytics.

## Create Database and Schemas

Run [`scripts/init_database.sql`](scripts/init_database.sql) in SQL Server Management Studio or Azure Data Studio.

The script creates a database named `DataWarehouse` and adds three schemas:

- `bronze` - stores raw source data
- `silver` - stores cleaned and standardized data
- `gold` - stores curated, analytics-ready data
