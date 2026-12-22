/*
--------------------------------------------------------------------------------------------
Script: Create silver Schemas Table
Purpose: This Script create tables in silver schema .
         This script shows the ddl structure for silver schema.
--------------------------------------------------------------------------------------------
*/

CREATE TABLE silver.crm_cust_info(
	cst_id	INT,
	cst_key VARCHAR(50),
	cst_firstname VARCHAR(50),
	cst_lastname VARCHAR(50),
	cst_marital_status VARCHAR(50),
	cst_gndr VARCHAR(50),
	cst_create_date DATE,
	dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE silver.crm_prd_info (
    prd_id          INT,
    cat_id          VARCHAR(50),
    prd_key         VARCHAR(50),
    prd_nm          VARCHAR(50),
    prd_cost        INT,
    prd_line        VARCHAR(50),
    prd_start_dt    DATE,
    prd_end_dt      DATE,
    dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE silver.crm_sales_details(
	sls_ord_num INT,
	sls_prd_key VARCHAR(50),
	sls_cust_id	INT,
	sls_order_dt DATE,
	sls_ship_dt	DATE,
	sls_due_dt DATE,
	sls_price INT,
	sls_quantity INT,
	sls_sales INT,
	dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE silver.erp_cust_az12(
	CID	VARCHAR(50),
	BDATE DATE,
	GEN VARCHAR(50),
	dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE silver.loc_a101(
CID	 VARCHAR(50),
CNTRY VARCHAR(50),
dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE silver.px_cat_g1v2(
	ID	VARCHAR(50),
	CAT	VARCHAR(50),
	SUBCAT VARCHAR(50),
	MAINTENANCE VARCHAR(50),
	dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
