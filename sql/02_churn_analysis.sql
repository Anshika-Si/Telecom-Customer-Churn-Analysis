-- 02_churn_analysis.sql
-- Purpose: Analyze customer churn patterns and identify key churn drivers
-- Dataset: IBM Telco Customer Churn
-- Database table: telco_customer_churn

-- 1. Churn by contract type
-- Business question:
-- Does contract type affect customer churn?

SELECT 
    contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM telco_customer_churn
GROUP BY contract
ORDER BY churn_rate_percentage DESC;

-- Insight:
-- Month-to-month customers have the highest churn rate at 42.71%.
-- One-year customers churn at 11.27%.
-- Two-year customers churn at only 2.83%.
-- This suggests longer contract commitments are strongly associated with lower churn.

-- 2. Churn by internet service
-- Business question:
-- Does internet service type affect customer churn?

SELECT 
    internet_service,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM telco_customer_churn
GROUP BY internet_service
ORDER BY churn_rate_percentage DESC;

-- Insight:
-- Fiber optic customers have the highest churn rate at 41.89%.
-- DSL customers churn at 18.96%.
-- Customers with no internet service churn at only 7.40%.
-- This suggests fiber optic customers may need deeper investigation, especially around pricing, service quality, or customer support.

-- 3. Churn by payment method
-- Business question:
-- Does payment method affect customer churn?

SELECT 
    payment_method,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM telco_customer_churn
GROUP BY payment_method
ORDER BY churn_rate_percentage DESC;

-- Insight:
-- Electronic check customers have the highest churn rate at 45.29%.
-- Mailed check customers churn at 19.11%.
-- Bank transfer customers churn at 16.71%.
-- Credit card customers churn at 15.24%.
-- This suggests electronic check users may represent a high-risk customer segment.

-- 4. Churn by tenure group
-- Business question:
-- Are newer customers more likely to churn?

SELECT 
    CASE 
        WHEN tenure_months::INT <= 12 THEN '0-12 months'
        WHEN tenure_months::INT <= 24 THEN '13-24 months'
        WHEN tenure_months::INT <= 48 THEN '25-48 months'
        ELSE '49+ months'
    END AS tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM telco_customer_churn
GROUP BY tenure_group
ORDER BY churn_rate_percentage DESC;

-- Insight:
-- Customers with 0-12 months tenure have the highest churn rate at 47.44%.
-- Customers with 13-24 months tenure churn at 28.71%.
-- Customers with 25-48 months tenure churn at 20.39%.
-- Customers with 49+ months tenure churn at only 9.51%.
-- This suggests that the first year is the highest-risk period for customer churn.

-- 5. Churn by monthly charge group
-- Business question:
-- Do customers with higher monthly charges churn more?

SELECT 
    CASE 
        WHEN monthly_charges::NUMERIC < 35 THEN 'Low charge (<35)'
        WHEN monthly_charges::NUMERIC < 70 THEN 'Medium charge (35-69.99)'
        ELSE 'High charge (70+)'
    END AS monthly_charge_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM telco_customer_churn
GROUP BY monthly_charge_group
ORDER BY churn_rate_percentage DESC;

-- Insight:
-- High-charge customers have the highest churn rate at 35.48%.
-- Medium-charge customers churn at 23.65%.
-- Low-charge customers churn at only 10.86%.
-- This suggests that higher monthly charges are associated with higher customer churn.