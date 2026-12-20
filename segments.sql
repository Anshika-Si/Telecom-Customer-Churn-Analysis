-- Extension. Run on the projected customer table in PostgreSQL or SQLite.
-- Each customer is assigned to exactly one group. The order of CASE matters.
WITH assigned AS (
  SELECT customer_key, churn_value,
    CASE
      WHEN contract = 'Month-to-month' AND internet_service = 'Fiber optic'
        AND payment_method = 'Electronic check' THEN 'A'
      WHEN contract = 'Month-to-month' AND internet_service = 'Fiber optic' THEN 'B'
      WHEN contract = 'Month-to-month' THEN 'C'
      WHEN contract = 'One year' THEN 'D'
      WHEN contract = 'Two year' THEN 'E'
    END AS code
  FROM customers
), totals AS (
  SELECT code, COUNT(*) AS customers_n, SUM(churn_value) AS churned
  FROM assigned GROUP BY code
), actions(code, proposal) AS (
  VALUES ('A','Test a proactive support call'),
         ('B','Review fiber reliability and pricing'),
         ('C','Test onboarding for new subscribers'),
         ('D','Test renewal reminders'),
         ('E','Monitor renewals and complaints')
)
SELECT t.code, t.customers_n, t.churned,
       ROUND(100.0 * t.churned / t.customers_n, 2) AS churn_pct,
       ROUND(100.0 * t.churned / SUM(t.churned) OVER (), 2) AS share_of_all_losses_pct,
       DENSE_RANK() OVER (ORDER BY 1.0 * t.churned / t.customers_n DESC) AS risk_rank,
       a.proposal
FROM totals t LEFT JOIN actions a ON a.code = t.code
ORDER BY risk_rank;
