
# SQL Data Warehouse (PostgreSQL, Medallion Architecture)

A hands-on data engineering project that organises CRM and ERP CSV extracts into Bronze, Silver and Gold layers, ending in a star schema and a Tableau sales dashboard. The warehouse is built with plain SQL and PL/pgSQL.

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?logo=postgresql&logoColor=white)
![PL/pgSQL](https://img.shields.io/badge/PL%2FpgSQL-stored_procedures-336791)
![Architecture](https://img.shields.io/badge/architecture-medallion-B08D57)
![Model](https://img.shields.io/badge/model-star_schema-2E7D32)
![Tableau](https://img.shields.io/badge/Tableau-dashboard-E97627)

[Repository](https://github.com/codebynishan/sql-data-warehouse)

**Contents:** [Overview](#overview) · [Dashboard](#dashboard) · [Architecture](#architecture) · [Data model](#data-model) · [Status](#project-status) · [Repository](#repository-structure) · [Quick start](#quick-start) · [SQL highlights](#sql-highlights) · [Skills](#skills-demonstrated) · [Roadmap](#future-improvements) · [Docs](#documentation)

## Overview

Customer, product and sales data arrives from two systems (CRM and ERP) with coded values, inconsistent identifiers and duplicate records. Reporting directly on those files would mean repeating the cleanup in every query. This warehouse does the cleanup once, in the database, and presents customers, products and sales as three views.

| Layer | What it holds | Implementation |
|---|---|---|
| Bronze | Source data as loaded | 6 tables, truncate and `COPY` |
| Silver | Cleaned and standardised data | 6 tables, truncate and `INSERT ... SELECT` |
| Gold | Analytics-ready model | 2 dimension views, 1 fact view |

## Dashboard

A Tableau dashboard on the Gold layer presents sales, orders and quantity, the sales trend, sales by country and top product subcategories.

![Executive Sales and Customer Analytics dashboard in Tableau](docs/images/tableau-dashboard.jpg)

See [dashboard documentation](docs/dashboard.md) for the connection steps and queries for checking the figures.

## Architecture

![Data architecture: CRM and ERP CSV files through Bronze, Silver and Gold layers to BI tools](docs/images/data-architecture.png)

In this repository the BI tool used is Tableau; there is no Power BI report.

Bronze is loaded by `bronze.load_bronze()`. Details: [architecture](docs/architecture.md) and [data flow](docs/data-flow.md).

## Data model

```mermaid
erDiagram
    dim_customers ||--o{ fact_sales : customer_key
    dim_product ||--o{ fact_sales : product_key
```

The fact view is intended to hold one row per order and product line. See [the data model](docs/data-model.md) for columns and a known grain issue.

## Project status

The layer design and transformation logic are written, but **the committed scripts do not yet run end to end**. Tests on PostgreSQL 16 with a small synthetic dataset found:

- Table names and some column types in the DDL do not match what the load procedures expect.
- `gold.fact_sales` duplicates rows when a product has several historical versions.
- CRM gender does not take priority over ERP gender, and a zero price can reset a sales amount to zero.

The [setup guide](docs/setup-guide.md) gives a local workaround for the run errors. All findings are in [known limitations](docs/project-decisions.md#known-limitations).

## Repository structure

```text
sql-data-warehouse/
├── README.md
├── dataset/                  # placeholder only; CSV files are not committed
├── docs/                     # technical documentation and dashboard image
├── scripts/
│   ├── init_database.sql     # database and schemas
│   ├── bronze/
│   │   ├── ddl_bronze.sql        # raw tables
│   │   └── proc_load_bronze.sql  # CSV -> Bronze
│   ├── silver/
│   │   ├── ddl_silver.sql        # cleaned tables
│   │   └── proc_load_silver.sql  # Bronze -> Silver
│   └── gold/
│       └── ddl_gold.sql          # dimension and fact views
└── test/
    └── quality_checks.sql    # exploratory data quality queries
```

## Technologies

| Technology | Use in this project |
|---|---|
| PostgreSQL | Database, schemas, tables and views |
| PL/pgSQL | The two load procedures |
| `COPY` | Server-side CSV ingestion |
| `psql` | Running scripts |
| Tableau Desktop | Sales dashboard on the Gold layer |
| Git / GitHub | Version control |

## Quick start

You need PostgreSQL, `psql`, a role allowed to read server files, and the six source CSVs, which are **not included** in this repository.

```bash
git clone https://github.com/codebynishan/sql-data-warehouse.git
cd sql-data-warehouse
```

Then follow the [setup guide](docs/setup-guide.md), which covers file paths, execution order, the workaround and verification.

## SQL highlights

Keep one record per customer (from `proc_load_silver.sql`):

```sql
SELECT *,
    ROW_NUMBER() OVER(PARTITION BY cst_id ORDER BY cst_create_date DESC) AS DUB
FROM bronze.crm_cust_info
WHERE cst_id IS NOT NULL
```

Derive each product version's end date from the next version's start date:

```sql
(LEAD(prd_start_dt::DATE) OVER(PARTITION BY prd_key ORDER BY prd_start_dt) - 1) AS prd_end_dt
```

The repository does not yet contain business analysis queries. More examples are in [SQL implementation](docs/sql-implementation.md).

## Skills demonstrated

- Layered (medallion) warehouse design with separate schemas
- Full-refresh ELT using stored procedures
- Deduplication, code standardisation and key conforming across two sources
- Window functions (`ROW_NUMBER`, `LEAD`)
- Dimensional modelling with surrogate keys
- Data profiling queries for quality investigation
- Dashboard design in Tableau

