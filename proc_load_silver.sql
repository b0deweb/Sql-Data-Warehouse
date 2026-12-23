SELECT DISTINCT gen,
       CASE WHEN UPPER(TRIM(gen)) IN ('M', 'MALE') THEN 'Male'
            WHEN UPPER(TRIM(gen)) IN ('F', 'FEMALE') THEN 'Female'
            ELSE 'n/a'
       END AS gen_standardized
FROM Bronze.erp_cust_az12;