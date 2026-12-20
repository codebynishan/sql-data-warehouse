/*
========================================
Create Database and Schemas
========================================

This script creates the DataWarehouse database and its bronze,
silver, and gold schemas using PostgreSQL psql.

1. Connect to PostgreSQL as a user that can create databases.
2. Run this script with psql.
3. The script creates the database if it does not exist.
4. It then switches to DataWarehouse and creates each schema if needed.

Bronze: Stores raw source data.
Silver: Stores cleaned and standardized data.
Gold: Stores curated, analytics-ready data.
*/

\set ON_ERROR_STOP on

SELECT 'CREATE DATABASE DataWarehouse'
WHERE NOT EXISTS (
    SELECT FROM pg_database
    WHERE datname = 'DataWarehouse'
)
\gexec

\connect DataWarehouse

CREATE SCHEMA IF NOT EXISTS bronze;
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;
