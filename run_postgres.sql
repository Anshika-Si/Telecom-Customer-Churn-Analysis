-- From this folder run psql -d YOUR_DATABASE -f run_postgres.sql
\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE customers(
 customer_key int primary key, contract text, internet_service text,
 payment_method text, tenure_months int, tenure_band text,
 monthly_charges numeric, charge_band text, churn_value int,
 churn_reason text, segment text
);
\copy customers FROM 'Customers.csv' WITH (FORMAT csv, HEADER true)
SELECT COUNT(*) AS customers_n, SUM(churn_value) AS churned,
       ROUND(100.0 * SUM(churn_value) / COUNT(*), 2) AS churn_pct
FROM customers;
\i segments.sql
ROLLBACK;
