/*
===============================================================================
Stored Procedure : Load Bronze Layer (Source -> Bronze)
===============================================================================
Objectif du Script :
    Cette Stored Procedure charge les données dans le schema 'bronze' à partir de fichiers CSV externes.
    Elle effectue les actions suivantes :
    - Effectue un TRUNCATE des tables bronze avant de charger les données.
    - Utilise la commande `BULK INSERT` pour charger les données des fichiers CSV vers les tables bronze.

Parameters :
    Aucun.
    Cette Stored Procedure n'accepte aucun paramètre et ne retourne aucune valeur.

Exemple d'utilisation :
    EXEC Bronze.load_bronze;
===============================================================================
*/
CREATE OR ALTER PROCEDURE Bronze.load_bronze AS
BEGIN
    DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
    BEGIN TRY

        PRINT'===============================';
        PRINT'Loading Bronze layer';
        PRINT'===============================';

        PRINT'-------------------------------';
        PRINT'Loading CRM tables';
        PRINT'-------------------------------';
        PRINT''

        SET @batch_start_time = GETDATE()
        SET @start_time = GETDATE()
        PRINT'>> Truncating Table Bronze.crm_cust_info';
        TRUNCATE TABLE Bronze.crm_cust_info

        PRINT'>> Inserting data Into: Bronze.crm_cust_info';
        BULK INSERT Bronze.crm_cust_info
        FROM '/var/opt/mssql/data/datasets/source_crm/cust_info.csv'
        WITH(
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        )
        SET @end_time = GETDATE()
        PRINT'>> Load Duration: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS NVARCHAR) + 'seconds'
        PRINT''

        SET @start_time = GETDATE()
        PRINT'>> Truncating Table Bronze.crm_prd_info';
        TRUNCATE TABLE Bronze.crm_prd_info

        PRINT'>> Inserting data Bronze.crm_prd_info';
        BULK INSERT Bronze.crm_prd_info
        FROM '/var/opt/mssql/data/datasets/source_crm/prd_info.csv'
        WITH(
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        )
        SET @end_time = GETDATE()
        PRINT'>> Load Duration: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS NVARCHAR) + 'seconds'
        PRINT''


        SET @start_time = GETDATE()
        PRINT'>> Truncating data Bronze.crm_sales_details';
        TRUNCATE TABLE Bronze.crm_sales_details

        PRINT'>> Inserting data Bronze.crm_sales_details';
        BULK INSERT Bronze.crm_sales_details
        FROM '/var/opt/mssql/data/datasets/source_crm/sales_details.csv'
        WITH(
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        )
        SET @end_time = GETDATE()
        PRINT'>> Load Duration: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS NVARCHAR) + 'seconds'
        PRINT''


        PRINT'-------------------------------';
        PRINT'Loading ERP tables';
        PRINT'-------------------------------';

        SET @start_time = GETDATE()
        PRINT'>> Truncating data Bronze.erp_cust_az12';
        TRUNCATE TABLE Bronze.erp_cust_az12

        PRINT'>> Inserting data Bronze.erp_cust_az12';
        BULK INSERT Bronze.erp_cust_az12
        FROM '/var/opt/mssql/data/datasets/source_erp/cust_az12.csv'
        WITH(
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        )
        SET @end_time = GETDATE()
        PRINT'>> Load Duration: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS NVARCHAR) + 'seconds'
        PRINT''

        SET @start_time = GETDATE()
        PRINT'>> Truncating data Bronze.erp_loc_a101';
        TRUNCATE TABLE Bronze.erp_loc_a101

        PRINT'>> Inserting data Bronze.erp_loc_a101';
        BULK INSERT Bronze.erp_loc_a101
        FROM '/var/opt/mssql/data/datasets/source_erp/loc_a101.csv'
        WITH(
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        )
        SET @end_time = GETDATE()
        PRINT'>> Load Duration: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS NVARCHAR) + 'seconds'
        PRINT''

        SET @start_time = GETDATE()
        PRINT'>> Truncating data Bronze.erp_px_cat_g1v2';
        TRUNCATE TABLE Bronze.erp_px_cat_g1v2

        PRINT'>> Inserting data Bronze.erp_px_cat_g1v2';
        BULK INSERT Bronze.erp_px_cat_g1v2
        FROM '/var/opt/mssql/data/datasets/source_erp/px_cat_g1v2.csv'
        WITH(
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE()
        PRINT'>> Load Duration: ' + CAST(DATEDIFF(SECOND,@start_time,@end_time) AS NVARCHAR) + 'seconds'
        PRINT''

        SET @batch_end_time = GETDATE()
        PRINT'Loading Bronze Layer is Completed'
        PRINT'  >> Total Load Duration: ' + CAST(DATEDIFF(SECOND,@batch_start_time,@batch_end_time) AS NVARCHAR) + 'seconds'
        PRINT'---------------------------------'
    END TRY
    BEGIN CATCH
        PRINT '====================================';
        PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER';
        PRINT 'ERROR MESSAGE' + ERROR_MESSAGE();
        PRINT 'ERROR MESSAGE' + CAST (ERROR_NUMBER() AS NVARCHAR);
        PRINT 'ERROR MESSAGE' + CAST (ERROR_STATE() AS NVARCHAR);
        PRINT '====================================';
    END CATCH
END
