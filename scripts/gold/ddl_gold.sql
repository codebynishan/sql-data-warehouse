/*
--------------------------------------------------------------------------------------------------
Script: Create Gold View
Purpose:
          This script creates view for the gold layer in the data warehouse.
          The gold layer represent the final dimension and fact tables (star schema)
--------------------------------------------------------------------------------------------------
*/

CREATE VIEW  gold.dim_customers AS
SELECT 
ROW_NUMBER() OVER (ORDER BY cst_id) as customer_key,
cu.cst_id AS customer_id,
cu.cst_key AS customer_number,
cu.cst_firstname AS first_name,
cu.cst_lastname AS last_name,
cu.cst_marital_status AS marital_status,
CASE 
	WHEN cu.cst_gndr != 'n/a' THEN ca.gen
	ELSE COALESCE(ca.gen,'n/a')
END AS gender,
cu.cst_create_date AS create_date,
ca.bdate AS birthdate,
la.cntry AS country
FROM silver.crm_cust_info AS cu
LEFT JOIN silver.erp_cust_az12 ca
ON cu.cst_key = ca.cid
LEFT JOIN silver.erp_loc_a101 la
ON cu.cst_key = la.cid;

CREATE VIEW  gold.dim_product AS
SELECT 
ROW_NUMBER() OVER (ORDER BY prd_key,prd_start_dt) as product_key,
pd.prd_id AS product_id,
pd.cat_id AS category_id,
pd.prd_key AS product_number,
pd.prd_cost AS product_cost,
pd.prd_line AS product_line,
pc.cat AS category,
pc.subcat AS sub_category,
pc.maintenance,
pd.prd_start_dt AS product_start_date
FROM silver.crm_prd_info AS pd
LEFT JOIN silver.erp_px_cat_g1v2 PC
ON pd.cat_id = pc.id;


CREATE OR REPLACE VIEW gold.fact_sales AS
SELECT
    sls.sls_ord_num  AS order_number,
    pr.product_key   AS product_key,
    cu.customer_key  AS customer_key,
    sls.sls_order_dt AS order_date,
    sls.sls_ship_dt  AS shipping_date,
    sls.sls_due_dt   AS due_date,
    sls.sls_sales    AS sales_amount,
    sls.sls_quantity AS quantity,
    sls.sls_price    AS price
FROM silver.crm_sales_details AS sls
LEFT JOIN gold.dim_product AS pr
    ON sls.sls_prd_key = pr.product_number
LEFT JOIN gold.dim_customers AS cu
    ON sls.sls_cust_id = cu.customer_id;

SELECT * FROM gold.fact_sales;
