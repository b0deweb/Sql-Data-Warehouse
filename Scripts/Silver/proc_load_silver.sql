/*
===============================================================================
Stored Procedure : Chargement du Silver Layer (Bronze -> Silver)
===============================================================================
Objectif du script :
    Cette stored procedure exécute le processus ETL (Extract, Transform, Load)
    pour alimenter les tables du schema 'silver' à partir du schema 'bronze'.
Actions effectuées :
    - Effectue un TRUNCATE des tables Silver.
    - Insère les données transformées et nettoyées de Bronze dans les tables
      Silver.

Paramètres :
    Aucun.
    Cette stored procedure n'accepte aucun paramètre et ne retourne aucune
    valeur.

Exemple d'utilisation :
    EXEC Silver.load_silver;
===============================================================================
*/

CREATE OR ALTER PROCEDURE Silver.load_silver AS
BEGIN
    DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
    BEGIN TRY

        PRINT'===============================';
        PRINT'Loading Silver layer';
        PRINT'===============================';

        PRINT'-------------------------------';
        PRINT'Loading CRM tables';
        PRINT'-------------------------------';
        PRINT''
        SET @batch_start_time = GETDATE()  
        SET @start_time = GETDATE()  
        PRINT'>>Truncating data Silver.crm_cust_info';
        TRUNCATE TABLE Silver.crm_cust_info;
        PRINT'>>Inserting data Silver.crm_cust_info';
        INSERT INTO Silver.crm_cust_info (
            csd_id,
            cst_key,
            cst_firstname,
            cst_lastname,
            cst_material_status,
            cst_gndr,
            cst_create_date
        )

        SELECT
            csd_id,
            cst_key,
            TRIM(cst_firstname) AS cst_firstname,
            TRIM(cst_lastname) AS cst_lastname,
            CASE WHEN UPPER(TRIM(cst_material_status)) = 'S' THEN 'Single'
                WHEN UPPER(TRIM(cst_material_status)) = 'M' THEN 'Married'
                ELSE 'n/a'
            END AS cst_material_status,
            CASE WHEN UPPER(TRIM(cst_gndr)) = 'M' THEN 'Male'
                WHEN UPPER(TRIM(cst_gndr)) = 'F' THEN 'Female'
                ELSE 'n/a'
            END AS cst_gndr, 
            cst_create_date
        FROM (
            SELECT 
            *,
            ROW_NUMBER() OVER(PARTITION BY csd_id ORDER BY cst_create_date DESC) AS new_date
            FROM Bronze.crm_cust_info
            WHERE csd_id IS NOT NULL
            )t
        WHERE new_date = 1 
        SET @end_time = GETDATE()
        PRINT'>> Load Duration: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS NVARCHAR) + 'seconds'
        PRINT''

        -----------------------------------------------------------------------------------
        SET @start_time = GETDATE()
        PRINT'>>Truncating data Silver.crm_prd_info';
        TRUNCATE TABLE Silver.crm_prd_info;
        PRINT'>>Inserting data Silver.crm_prd_info';
        INSERT INTO Silver.crm_prd_info (
            prd_id,
            cat_id,
            prd_key,
            prd_nm,
            prd_cost,
            prd_line,
            prd_start_dt,
            prd_end_dt
        )
        SELECT prd_id,
            REPLACE(SUBSTRING(prd_key,1,5), '-', '_') AS cad_id,
            SUBSTRING(prd_key,7,LEN(prd_key)) AS prd_key,
            prd_nm,
            ISNULL(prd_cost, 0) AS prd_cost,
            CASE UPPER(TRIM(prd_line))
            WHEN 'M' THEN 'Mountain'
                    WHEN 'R' THEN 'Road'
                    WHEN 'T' THEN 'Touring'
                    WHEN 'S' THEN 'Other Sales'
                    ELSE 'n/a'
            END AS prd_line,
            CAST(prd_start_dt AS DATE) AS prd_start_dt,
            CAST(LEAD(prd_start_dt) OVER (PARTITION BY prd_key ORDER BY prd_start_dt) -1 AS DATE) AS prd_end_dt  
        FROM Bronze.crm_prd_info;
        SET @end_time = GETDATE()
        PRINT'>> Load Duration: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS NVARCHAR) + 'seconds'
        PRINT''

        -----------------------------------------------------------------------------------
        SET @start_time = GETDATE()
        PRINT'>>Truncating data Silver.crm_sales_details';
        TRUNCATE TABLE Silver.crm_sales_details;
        PRINT'>>Inserting data Silver.crm_sales_details';
        INSERT INTO Silver.crm_sales_details (
            sls_ord_num,
            sls_prd_key,
            sls_cust_id,
            sls_order_dt,
            sls_ship_dt,
            sls_due_dt,
            sls_sales,
            sls_quantity,
            sls_price
        )
        SELECT sls_ord_num,
            sls_prd_key,
            sls_cust_id,
            CASE WHEN sls_order_dt = 0 OR LEN(sls_order_dt) != 8 THEN NULL
                    ELSE CAST(CAST(sls_order_dt AS VARCHAR) AS DATE)
            END AS sls_order_dt,
            CASE WHEN sls_ship_dt = 0 OR LEN(sls_ship_dt) != 8 THEN NULL
                    ELSE CAST(CAST(sls_ship_dt AS VARCHAR) AS DATE)
            END AS sls_ship_dt,
            CASE WHEN sls_due_dt = 0 OR LEN(sls_due_dt) != 8 THEN NULL
                    ELSE CAST(CAST(sls_due_dt AS VARCHAR) AS DATE)
            END AS sls_due_dt,
            CASE WHEN sls_sales IS NULL OR sls_sales <=0 OR sls_sales != sls_quantity * ABS(sls_price) THEN sls_quantity * ABS(sls_price)
                    ELSE sls_sales
            END AS sls_sales,
            sls_quantity,
            CASE WHEN sls_price IS NULL or sls_price <=0 THEN sls_sales / NULLIF(sls_quantity, 0)
                    ELSE sls_price
            END AS sls_price
        FROM Bronze.crm_sales_details;
        SET @end_time = GETDATE()
        PRINT'>> Load Duration: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS NVARCHAR) + 'seconds'
        PRINT''
        -----------------------------------------------------------------------------------

        PRINT'-------------------------------';
        PRINT'Loading ERP tables';
        PRINT'-------------------------------';
        PRINT''

        SET @start_time = GETDATE()
        PRINT'>>Truncating data Silver.erp_cust_az12';
        TRUNCATE TABLE Silver.erp_cust_az12;
        PRINT'>>Inserting data Silver.erp_cust_az12';
        INSERT INTO Silver.erp_cust_az12 (
        cid,
        bdate,
        gen
        )
        SELECT
            CASE WHEN cid LIKE 'NAS%' THEN SUBSTRING(cid, 4, LEN(cid))
                ELSE cid
            END AS cid,
            CASE WHEN bdate > GETDATE() THEN NULL
                ELSE bdate
            END AS bdate,
        --Pourquoi: on a besoin de faire un nettoyage sur la colonne gen, parce que dans le fichier source il y a des valeurs avec des espaces et des retours chariots
            CASE WHEN UPPER(TRIM(REPLACE(REPLACE(gen, NCHAR(13), N''), NCHAR(10), N''))) IN ('M', 'MALE') THEN 'Male'
                WHEN UPPER(TRIM(REPLACE(REPLACE(gen, NCHAR(13), N''), NCHAR(10), N''))) IN ('F', 'FEMALE') THEN 'Female'
                ELSE 'n/a'
            END AS gen
        FROM Bronze.erp_cust_az12
        SET @end_time = GETDATE()
        PRINT'>> Load Duration: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS NVARCHAR) + 'seconds'
        PRINT''
        -----------------------------------------------------------------------------------

        SET @start_time = GETDATE()
        PRINT'>>Truncating data Silver.erp_loc_a101';
        TRUNCATE TABLE Silver.erp_loc_a101;
        PRINT'>>Inserting data Silver.erp_loc_a101';
        INSERT INTO Silver.erp_loc_a101 (
            cid,
            cntry
        )
        SELECT REPLACE(cid, '-', '') AS cid,
        --Pourquoi: on a besoin de faire un nettoyage sur la colonne gen, parce que dans le fichier source il y a des valeurs avec des espaces et des retours chariots
            CASE WHEN TRIM(REPLACE(REPLACE(cntry, NCHAR(13), N''), NCHAR(10), N'')) = 'DE' THEN 'Germany'
                    WHEN TRIM(REPLACE(REPLACE(cntry, NCHAR(13), N''), NCHAR(10), N'')) IN ('US', 'USA') THEN 'United States'
                    WHEN TRIM(REPLACE(REPLACE(cntry, NCHAR(13), N''), NCHAR(10), N'')) = '' OR cntry IS NULL THEN 'n/a'
                    ELSE REPLACE(REPLACE(cntry, NCHAR(13), N''), NCHAR(10), N'')
                END AS cntry
        FROM Bronze.erp_loc_a101
        SET @end_time = GETDATE()
        PRINT'>> Load Duration: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS NVARCHAR) + 'seconds'
        PRINT''

        -----------------------------------------------------------------------------------

        SET @start_time = GETDATE()
        PRINT'>>Truncating data Silver.erp_px_cat_g1v2';
        TRUNCATE TABLE Silver.erp_px_cat_g1v2;
        PRINT'>>Inserting data Silver.erp_px_cat_g1v2';
        INSERT INTO Silver.erp_px_cat_g1v2 (
            id,
            cat,
            subcat,
            maintenanace
        )   
        SELECT id,
            cat,
            subcat,
        --Pourquoi: on a besoin de faire un nettoyage sur la colonne gen, parce que dans le fichier source il y a des valeurs avec des espaces et des retours chariots
            (REPLACE(REPLACE(maintenanace, NCHAR(13), N''), NCHAR(10), N'')) AS maintenanace
        FROM Bronze.erp_px_cat_g1v2;
        SET @end_time = GETDATE()
        PRINT'>> Load Duration: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS NVARCHAR) + 'seconds'
        PRINT''

        SET @batch_end_time = GETDATE()
        PRINT'Loading Silver Layer is Completed'
        PRINT'  >> Total Load Duration: ' + CAST(DATEDIFF(SECOND,@batch_start_time,@batch_end_time) AS NVARCHAR) + 'seconds'
        PRINT'---------------------------------'
    END TRY
    BEGIN CATCH
        PRINT '====================================';
        PRINT 'ERROR OCCURED DURING LOADING SILVER LAYER';
        PRINT 'ERROR MESSAGE' + ERROR_MESSAGE();
        PRINT 'ERROR MESSAGE' + CAST (ERROR_NUMBER() AS NVARCHAR);
        PRINT 'ERROR MESSAGE' + CAST (ERROR_STATE() AS NVARCHAR);
        PRINT '====================================';
    END CATCH
END