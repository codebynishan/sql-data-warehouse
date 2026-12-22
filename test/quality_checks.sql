/*
-----------------------------------------------------------------------------------------------------
Quality Checks

Purpose: This script perform various quality checks for the data consistency,accuracy
          and standardization for silver layer.
          It checks for:
          - Nulls and Duplicate 
          - Unwanted Spaces 
          - Data consistency and standardlization 
          - Invalid date ranges and orders
          - Data consistency between fields

Usage Note:
          - Run this to investigate data in bronze layer and prepare data for silver layer 
-----------------------------------------------------------------------------------------------------
*/

-- Table : crm_cust_info
SELECT * FROM bronze.crm_cust_info;
-- check the duplicate and nulls in the primary key  
SELECT cst_id,
COUNT(*) 
FROM bronze.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1 OR cst_id is NULL;

-- check unwanted spaces in the string column data 
SELECT 
cst_firstname
FROM bronze.crm_cust_info
WHERE cst_firstname != TRIM(cst_firstname);

SELECT 
cst_lastname
FROM bronze.crm_cust_info
WHERE cst_lastname != TRIM(cst_lastname);

-- checking data consistency and standardlization 
SELECT DISTINCT(cst_marital_status)
FROM  bronze.crm_cust_info;

SELECT DISTINCT(cst_gndr)
FROM  bronze.crm_cust_info;

-- Table :crm_prd_info
SELECT * FROM bronze.crm_prd_info;

-- check unwanted spaces in the string column data 
SELECT 
prd_nm
FROM bronze.crm_prd_info
WHERE prd_nm != TRIM(prd_nm);

-- check the duplicate and nulls in the primary key  
SELECT prd_id,
COUNT(*) 
FROM bronze.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1 OR prd_id is NULL;

-- check nulls and negative numbers 
SELECT prd_cost
FROM bronze.crm_prd_info
WHERE prd_cost is null or prd_cost < 0;

-- checking data consistency and standardlization 
SELECT DISTINCT(prd_line)
FROM  bronze.crm_prd_info;

 -- checks for invalid date orders
 SELECT *
 FROM  bronze.crm_prd_info
 WHERE prd_end_dt < prd_start_dt;
 
-- Table: crm_sales_details
SELECT * FROM bronze.crm_sales_details;

-- check the duplicate and nulls in the primary key  
SELECT 
    sls_ord_num,
    sls_prd_key,
    COUNT(*) AS duplicate_count
FROM bronze.crm_sales_details
GROUP BY sls_ord_num, sls_prd_key
HAVING COUNT(*) > 1 OR sls_ord_num IS NULL;

-- check unwanted spaces in the string column data 
SELECT 
sls_ord_num
FROM bronze.crm_sales_details
WHERE sls_ord_num != TRIM(sls_ord_num);

-- check invalid date 
SELECT 
NULLIF(sls_order_dt,0)sls_order_dt
FROM bronze.crm_sales_details
WHERE sls_order_dt <= 0 OR LENGTH(sls_order_dt::TEXT) != 8 OR sls_order_dt >205001 OR  sls_order_dt<19000101;

SELECT 
NULLIF(sls_ship_dt,0)sls_ship_dt
FROM bronze.crm_sales_details
WHERE sls_ship_dt <= 0 OR LENGTH(sls_ship_dt::TEXT) != 8 OR sls_ship_dt >205001 OR  sls_ship_dt<19000101;

SELECT 
NULLIF(sls_due_dt,0)sls_due_dt
FROM bronze.crm_sales_details
WHERE sls_due_dt <= 0 OR LENGTH(sls_due_dt::TEXT) != 8 OR sls_due_dt >205001 OR  sls_due_dt<19000101;

SELECT * FROM bronze.crm_sales_details
WHERE sls_order_dt > sls_ship_dt OR sls_order_dt > sls_due_dt;

-- check data constitency  between sales,quantity,price
SELECT 
sls_quantity,
sls_sales,
sls_price
FROM bronze.crm_sales_details
WHERE sls_sales != sls_quantity * sls_price;
OR sls_sales IS NULL OR sls_quantity IS NULL OR sls_price IS NULL
OR sls_sales <= 0 OR sls_quantity <= 0 OR sls_price <= 0
ORDER BY sls_sales,sls_quantity,sls_price;

-- Table: erp_cust_az12
SELECT * FROM bronze.erp_cust_az12;
-- identify the outrange of the dates
SELECT  DISTINCT
bdate 
FROM bronze.erp_cust_az12
WHERE bdate < '1924-01-01' OR bdate > CURRENT_DATE;

-- data standrization and consistency
SELECT DISTINCT 
gen
FROM bronze.erp_cust_az12;

-- Table:erp_loc_a101
SELECT * FROM bronze.erp_loc_a101;

-- data standrization and consistency
SELECT DISTINCT 
cntry 
FROM bronze.erp_loc_a101;


-- Table:erp_px_cat_g1v2

SELECT * FROM bronze.erp_px_cat_g1v2;
-- check unwanted spaces
SELECT * FROM bronze.erp_px_cat_g1v2
WHERE 
cat != TRIM(cat) 
OR 
subcat != TRIM(subcat) 
OR 
maintenance != TRIM(maintenance);

-- data standrization and consistency
SELECT DISTINCT 
cat
FROM bronze.erp_px_cat_g1v2;

SELECT DISTINCT 
subcat
FROM bronze.erp_px_cat_g1v2;

SELECT *
FROM silver.erp_px_cat_g1v2;

