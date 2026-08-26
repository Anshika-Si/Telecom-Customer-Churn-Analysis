-- 01_data_validation.sql
-- Purpose: Validate imported IBM Telco Customer Churn dataset

-- 1. Count total rows
SELECT COUNT(*) AS total_rows
FROM telco_customer_churn;

-- 2. Preview first 10 rows
SELECT *
FROM telco_customer_churn
LIMIT 10;

-- 3. Count customers by churn label
SELECT 
    churn_label, 
    COUNT(*) AS customer_count
FROM telco_customer_churn
GROUP BY churn_label;

-- 4. Calculate overall churn rate
SELECT 
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM telco_customer_churn;