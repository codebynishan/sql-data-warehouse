/*
-------------------------------------------------------------------------------------------
Script: Creating Stored Procedure to load bronze layer(source -> bronze)
Purpose:
This Stored Procedure loads data into the bronze schema from the external source file.
It follow the following actions:
- Truncates the bronze tables before loading the data.
- Use the copy command to load data from csv files to bronze tables.

Using Command:
CALL bronze.load_bronze();
-------------------------------------------------------------------------------------------
*/




CREATE OR REPLACE PROCEDURE bronze.load_bronze()
LANGUAGE plpgsql
AS $$
BEGIN
	RAISE NOTICE'------------------------------------------------';
	RAISE NOTICE'Loading Bronze Layer';
	RAISE NOTICE'------------------------------------------------';

	RAISE NOTICE'------------------------------------------------';
	RAISE NOTICE'Loading CRM Table';
	RAISE NOTICE'------------------------------------------------';
    
	TRUNCATE TABLE bronze.crm_cust_info;
	RAISE NOTICE'>>Inserting data:bronze.crm_cust_info';
    COPY bronze.crm_cust_info
    FROM '/Users/Shared/01_datasets/source_crm/cust_info.csv'
    WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

    TRUNCATE TABLE bronze.crm_prd_info;
	RAISE NOTICE'>>Inserting data:bronze.crm_prd_info';
    COPY bronze.crm_prd_info
    FROM '/Users/Shared/01_datasets/source_crm/prd_info.csv'
    WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

    TRUNCATE TABLE bronze.crm_sales_details;
	RAISE NOTICE'>>Inserting data: bronze.crm_sales_details';
    COPY bronze.crm_sales_details
    FROM '/Users/Shared/01_datasets/source_crm/sales_details.csv'
    WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');


	RAISE NOTICE'------------------------------------------------';
	RAISE NOTICE'Loading CRM Table';
	RAISE NOTICE'------------------------------------------------';

    TRUNCATE TABLE bronze.erp_cust_az12;
	RAISE NOTICE'>>Inserting data:bronze.erp_cust_az12';
    COPY bronze.erp_cust_az12
    FROM '/Users/Shared/01_datasets/source_erp/CUST_AZ12.csv'
    WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

    TRUNCATE TABLE bronze.erp_loc_a101;
	RAISE NOTICE'>>Inserting data:bronze.erp_loc_a101';
    COPY bronze.erp_loc_a101
    FROM '/Users/Shared/01_datasets/source_erp/LOC_A101.csv'
    WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

    TRUNCATE TABLE bronze.erp_px_cat_g1v2;
	RAISE NOTICE'>>Inserting data:bronze.erp_px_cat_g1v2';
    COPY bronze.erp_px_cat_g1v2
    FROM '/Users/Shared/01_datasets/source_erp/PX_CAT_G1V2.csv'
    WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
END;
$$;
