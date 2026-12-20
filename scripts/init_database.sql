/*
========================================
Create Database and Schemas
========================================

This script explains how to create the DataWarehouse database and
schemas in SQL Server.

1. Connect to the SQL Server instance.
2. Run this script to create the DataWarehouse database if it does not exist.
3. Switch to the DataWarehouse database.
4. Create the bronze, silver, and gold schemas if they do not exist.

Bronze: Stores raw source data.
Silver: Stores cleaned and standardized data.
Gold: Stores curated, analytics-ready data.
*/

USE master;
GO

IF DB_ID(N'DataWarehouse') IS NULL
BEGIN
    CREATE DATABASE DataWarehouse;
END;
GO

USE DataWarehouse;
GO

IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = N'bronze'
)
BEGIN
    EXEC(N'CREATE SCHEMA bronze');
END;
GO

IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = N'silver'
)
BEGIN
    EXEC(N'CREATE SCHEMA silver');
END;
GO

IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = N'gold'
)
BEGIN
    EXEC(N'CREATE SCHEMA gold');
END;
GO
