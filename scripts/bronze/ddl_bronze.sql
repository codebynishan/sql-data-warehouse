/*
---------------------------------------------------------------------------------------------------------
Script : create bronze table
Purpose:
    This script create tables and columns in the bronze schema droping the exsting tables if it exists.
---------------------------------------------------------------------------------------------------------
*/

CREATE TABLE bronze.crm_cust_info(
	cst_id	INT,
	cst_key VARCHAR(50),
	cst_firstname VARCHAR(50),
	cst_lastname VARCHAR(50),
	cst_marital_status VARCHAR(50),
	cst_gndr VARCHAR(50),
	cst_create_date DATE
);

CREATE TABLE bronze.crm_prd_info(
	prd_id	INT,
	prd_key	VARCHAR(50),
	prd_nm	VARCHAR(50),
	prd_cost NUMERIC(10,2),
	prd_line VARCHAR(50),
	prd_start_dt DATE,
	prd_end_dt DATE
);

CREATE TABLE bronze.crm_sales_details(
	sls_ord_num INT,
	sls_prd_key VARCHAR(50),
	sls_cust_id	INT,
	sls_order_dt DATE,
	sls_ship_dt	DATE,
	sls_due_dt DATE,
	sls_sales NUMERIC(10,2),
	sls_quantity INT,
	sls_price NUMERIC(10,2)
);

CREATE TABLE bronze.erp_cust_az12(
	CID	VARCHAR(50),
	BDATE DATE,
	GEN VARCHAR(50)
);


CREATE TABLE bronze.loc_a101(
CID	 VARCHAR(50),
CNTRY VARCHAR(50)
);

CREATE TABLE bronze.px_cat_g1v2(
	ID	VARCHAR(50),
	CAT	VARCHAR(50),
	SUBCAT VARCHAR(50),
	MAINTENANCE VARCHAR(50)
);

  
