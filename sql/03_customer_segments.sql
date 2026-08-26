-- 03_customer_segments.sql
-- Purpose: Identify high-risk customer segments by combining multiple churn drivers
-- Dataset: IBM Telco Customer Churn
-- Database table: telco_customer_churn

-- 1. Churn by contract type and internet service
-- Business question:
-- Which contract + internet service combinations have the highest churn?

SELECT 
    contract,
    internet_service,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM telco_customer_churn
GROUP BY contract, internet_service
ORDER BY churn_rate_percentage DESC;

-- Insight:
-- Month-to-month customers with fiber optic internet have the highest churn rate at 54.61%.
-- This segment has 2,128 customers, out of which 1,162 churned.
-- This is significantly higher than the overall churn rate of 26.54%.
-- This suggests that fiber optic customers on flexible contracts are a major retention risk.

-- 2. Churn by contract type and payment method
-- Business question:
-- Which contract + payment method combinations have the highest churn?

SELECT 
    contract,
    payment_method,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM telco_customer_churn
GROUP BY contract, payment_method
ORDER BY churn_rate_percentage DESC;

-- Insight:
-- Month-to-month customers using electronic check have the highest churn rate at 53.73%.
-- This segment has 1,850 customers, out of which 994 churned.
-- This suggests that customers with flexible contracts and electronic check payments are a high-risk retention segment.

-- 3. Churn by tenure group and contract type
-- Business question:
-- Are newer month-to-month customers more likely to churn?

SELECT 
    CASE 
        WHEN tenure_months::INT <= 12 THEN '0-12 months'
        WHEN tenure_months::INT <= 24 THEN '13-24 months'
        WHEN tenure_months::INT <= 48 THEN '25-48 months'
        ELSE '49+ months'
    END AS tenure_group,
    contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM telco_customer_churn
GROUP BY tenure_group, contract
ORDER BY churn_rate_percentage DESC;

-- Insight:
-- Customers with 0-12 months tenure and month-to-month contracts have the highest churn rate at 51.35%.
-- This segment has 1,994 customers, out of which 1,024 churned.
-- This suggests that new customers on flexible contracts are a critical retention-risk segment.

-- 4. High-risk customer segment: contract + internet service + payment method
-- Business question:
-- Which customers are at highest risk when combining multiple churn drivers?

SELECT 
    contract,
    internet_service,
    payment_method,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM telco_customer_churn
WHERE TRIM(contract) = 'Month-to-month'
  AND TRIM(internet_service) = 'Fiber optic'
  AND TRIM(payment_method) = 'Electronic check'
GROUP BY contract, internet_service, payment_method;

-- Insight:
-- Customers with month-to-month contracts, fiber optic internet, and electronic check payments have a churn rate of 60.37%.
-- This segment contains 1,307 customers, out of which 789 churned.
-- This is more than double the overall churn rate of 26.54%.
-- This is a critical high-risk segment for retention targeting.

-- 5. Top churn reasons
-- Business question:
-- What are the most common reasons customers leave?

SELECT 
    churn_reason,
    COUNT(*) AS churned_customers
FROM telco_customer_churn
WHERE churn_label = 'Yes'
GROUP BY churn_reason
ORDER BY churned_customers DESC
LIMIT 10;

-- Insight:
-- The top churn reason is attitude of support person, with 192 churned customers.
-- Competitor-related reasons are also common, including higher download speeds, more data, better offers, and better devices.
-- Other important reasons include network reliability, product dissatisfaction, and high price.
-- This suggests churn is driven by customer service experience, competitor pressure, service quality, and price-value concerns.