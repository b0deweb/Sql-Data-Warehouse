/*
===============================================================================
DDL Script : Création des views Gold
===============================================================================
Objectif du script :
    Ce script crée des views pour le Gold layer dans le data warehouse.
    Le Gold layer représente les dimension et fact tables finales
    (Star Schema).

    Chaque view effectue des transformations et combine les données du
    Silver layer pour produire un dataset propre, enrichi et
    prêt pour le business.

Utilisation :
    - Ces views peuvent être interrogées directement pour l'analytics
      et le reporting.
===============================================================================
*/

-- =============================================================================
-- Create Dimension: Gold.dim_customers
-- =============================================================================

IF OBJECT_ID('Gold.dim_customers', 'V') IS NOT NULL
    DROP VIEW Gold.dim_customers;
GO

CREATE VIEW Gold.dim_customers AS
SELECT
    ROW_NUMBER() OVER (ORDER BY cst_id) AS customer_key,    -- Surrogate key
    ci.cst_id                           AS customer_id,
    ci.cst_key                          AS customer_number,
    ci.cst_firstname                    AS first_name,
    ci.cst_lastname                     AS last_name,
    la.cntry                            AS country,
    ci.cst_marital_status               AS marital_status,
    CASE
        WHEN ci.cst_gndr != 'n/a' THEN ci.cst_gndr -- CRM est prioritaire si disonible
        ELSE COALESCE(ca.gen, 'n/a')               -- Fallback a ERP si CRM est indisponible
    END                                 AS gender,
    ca.bdate                            AS birthdate,
    ci.cst_create_date                  AS create_date
FROM Silver.crm_cust_info ci
LEFT JOIN Silver.erp_cust_az12 ca
    ON ci.cst_key = ca.cid
LEFT JOIN Silver.erp_loc_a101 la
    ON ci.cst_key = la.cid;
GO

-- =============================================================================
-- Create Dimension: Gold.dim_products
-- =============================================================================
IF OBJECT_ID('Gold.dim_products', 'V') IS NOT NULL
    DROP VIEW Gold.dim_products;
GO

CREATE VIEW Gold.dim_products AS
SELECT
    ROW_NUMBER() OVER (ORDER BY pn.prd_start_dt, pn.prd_key) AS product_key, -- Surrogate key
    pn.prd_id       AS product_id,
    pn.prd_key      AS product_number,
    pn.prd_nm       AS product_name,
    pn.cat_id       AS category_id,
    pc.cat          AS category,
    pc.subcat       AS subcategory,
    pc.maintenance  AS maintenance,
    pn.prd_cost     AS cost,
    pn.prd_line     AS product_line,
    pn.prd_start_dt AS start_date
FROM silver.crm_prd_info pn
LEFT JOIN silver.erp_px_cat_g1v2 pc
    ON pn.cat_id = pc.id
WHERE pn.prd_end_dt IS NULL; -- Filterer les produits actifs uniquement (ceux sans date de fin)

GO

-- =============================================================================
-- Create Fact Table: Gold.fact_sales
-- =============================================================================
IF OBJECT_ID('Gold.fact_sales', 'V') IS NOT NULL
    DROP VIEW Gold.fact_sales;
GO
 
CREATE VIEW Gold.fact_sales AS
SELECT
    sd.sls_ord_num  AS order_number,
    pr.product_key  AS product_key,
    cu.customer_key AS customer_key,
    sd.sls_order_dt AS order_date,
    sd.sls_ship_dt  AS shipping_date,
    sd.sls_due_dt   AS due_date,
    sd.sls_sales    AS sales_amount,
    sd.sls_quantity AS quantity,
    sd.sls_price    AS price
FROM silver.crm_sales_details sd
LEFT JOIN Gold.dim_products pr
    ON sd.sls_prd_key = pr.product_number
LEFT JOIN Gold.dim_customers cu
    ON sd.sls_cust_id = cu.customer_id;

GO 