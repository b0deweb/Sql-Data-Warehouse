/*
===============================================================================
Quality Checks
===============================================================================
Objectif du script :
    Ce script effectue divers quality checks pour la cohérence, l'exactitude
    et la standardisation des données dans l'ensemble du schema 'silver'.
    Il inclut des vérifications pour :
    - Les primary keys NULL ou dupliquées.
    - Les espaces indésirables dans les champs de type string.
    - La standardisation et la cohérence des données.
    - Les plages et ordres de dates invalides.
    - La cohérence des données entre les champs liés.

Notes d'utilisation :
    - Exécutez ces checks après le chargement des données dans le Silver Layer.
    - Analysez et résolvez tout écart détecté lors des checks.
===============================================================================
*/

--------------------------------------
-- TABLE crm_cust_info ---------------
--------------------------------------
-- verifier les doublons dans la table crm_cust_info
-- expectation: aucune ligne ne doit être retournée

SELECT csd_id,
COUNT(*) AS total_records
FROM Silver.crm_cust_info
GROUP BY csd_id
HAVING COUNT(*) > 1 OR csd_id IS NULL;

-- verifie les espace dans les colonnes de type string
-- expectation: aucune ligne ne doit être retournée
SELECT cst_key
FROM Silver.crm_cust_info
WHERE cst_key != TRIM(cst_key);

SELECT cst_firstname
FROM Silver.crm_cust_info
WHERE cst_firstname != TRIM(cst_firstname);

SELECT cst_lastname
FROM Silver.crm_cust_info
WHERE cst_lastname != TRIM(cst_lastname);

-- data standardization & consistency check
SELECT DISTINCT cst_gndr
FROM Silver.crm_cust_info;

SELECT DISTINCT cst_material_status
FROM Silver.crm_cust_info;
--tester la table crm_cust_info apres le nettoyage et la transformation des données
SELECT * FROM Silver.crm_cust_info

--------------------------------------
-- TABLE crm_prd_info ---------------
--------------------------------------
-- verifier les doublons dans la table crm_prd_info
-- expectation: aucune ligne ne doit être retournée

SELECT prd_id,
COUNT(*) AS total_records
FROM Silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1 OR prd_id IS NULL;

-- verifie les espace dans les colonnes de type string
-- expectation: aucune ligne ne doit être retournée
SELECT prd_nm
FROM Silver.crm_prd_info
WHERE prd_nm != TRIM(prd_nm);

--verifie est ce que la colonne prd_cost est positive et non nulle
SELECT prd_cost
FROM Silver.crm_prd_info
WHERE prd_cost < 0 OR prd_cost IS NULL;

-- data standardization & consistency check
SELECT DISTINCT prd_line
FROM Silver.crm_prd_info;
-- checker des invalides dates order
SELECT * 
FROM Silver.crm_prd_info
WHERE prd_end_dt < prd_start_dt;

--------------------------------------
-- TABLE crm_sales_details ---------------
--------------------------------------
-- verifier les doublons dans la table sls_ord_num
-- expectation: aucune ligne ne doit être retournée
SELECT sls_ord_num
FROM Silver.crm_sales_details
WHERE sls_ord_num != TRIM(sls_ord_num);

--checker invalides dates order
SELECT NULLIF(sls_order_dt,0) AS sls_order_dt
FROM Silver.crm_sales_details
WHERE sls_order_dt <=0 OR LEN(sls_order_dt) != 8;

SELECT NULLIF(sls_ship_dt,0) AS sls_ship_dt
FROM Silver.crm_sales_details
WHERE sls_ship_dt <=0 OR LEN(sls_ship_dt) != 8;

SELECT NULLIF(sls_due_dt,0) AS sls_due_dt
FROM Silver.crm_sales_details
WHERE sls_due_dt <=0 OR LEN(sls_due_dt) != 8;

SELECT *
FROM Silver.crm_sales_details
WHERE sls_order_dt > sls_ship_dt OR sls_order_dt > sls_due_dt;

-- checker data consistency entre sales, quantity et price
-- Sales = Quantity * Price
-- values de sales, quantity et price doivent etre positive et non nulles
SELECT sls_sales, sls_quantity, sls_price
FROM Silver.crm_sales_details
WHERE sls_sales != sls_quantity * sls_price 
OR sls_sales <= 0 OR sls_quantity <= 0 OR sls_price <= 0
OR sls_sales IS NULL OR sls_quantity IS NULL OR sls_price IS NULL;

--------------------------------------
-- TABLE erp_cust_az12 ---------------
--------------------------------------
-- la date de naissance ne doit pas etre superieur a la date du jour 
SELECT bdate
FROM Silver.erp_cust_az12
WHERE bdate > GETDATE();

-- data standardization & consistency check
SELECT DISTINCT gen
FROM Silver.erp_cust_az12;

--------------------------------------
-- TABLE erp_loc_a101---------------
--------------------------------------

-- Data standardization & consistency check
SELECT DISTINCT cntry
FROM Silver.erp_loc_a101;

--------------------------------------
-- TABLE erp_px_cat_g1v2---------------
--------------------------------------
--checher les espaces dans les colonnes de type string
SELECT *
FROM Bronze.erp_px_cat_g1v2
WHERE cat != TRIM(cat) OR subcat != TRIM(subcat) OR maintenanace != TRIM(maintenanace);

-- Data standardization & consistency check
SELECT DISTINCT cat
FROM Bronze.erp_px_cat_g1v2;