/*
===============================================================================
Quality Checks
===============================================================================
Objectif du script :
    Ce script effectue des quality checks pour valider l'intégrité, la
    cohérence et l'exactitude du Gold Layer. Ces checks garantissent :
    - L'unicité des surrogate keys dans les dimension tables.
    - La referential integrity entre les fact et dimension tables.
    - La validation des relations dans le data model à des fins analytiques.

Notes d'utilisation :
    - Analysez et résolvez tout écart détecté lors des checks.
===============================================================================
*/

-- ====================================================================
-- Vérification de 'Gold.dim_customers'
-- ====================================================================
-- Vérification de l'unicité de la Customer Key dans Gold.dim_customers
-- Résultat attendu : Aucun résultat
SELECT
    customer_key,
    COUNT(*) AS duplicate_count
FROM Gold.dim_customers
GROUP BY customer_key
HAVING COUNT(*) > 1;

-- ====================================================================
-- Vérification de 'Gold.dim_products'
-- ====================================================================
-- Vérification de l'unicité de la Product Key dans Gold.dim_products
-- Résultat attendu : Aucun résultat
SELECT
    product_key,
    COUNT(*) AS duplicate_count
FROM Gold.dim_products
GROUP BY product_key
HAVING COUNT(*) > 1;

-- ====================================================================
-- Vérification de 'Gold.fact_sales'
-- ====================================================================
-- Checker la referential integrity entre Gold.fact_sales et les dimension tables
-- Résultat attendu : Aucun résultat
SELECT *
FROM Gold.fact_sales f
LEFT JOIN Gold.dim_customers c
ON c.customer_key = f.customer_key
LEFT JOIN Gold.dim_products p
ON p.product_key = f.product_key
WHERE p.product_key IS NULL OR c.customer_key IS NULL
