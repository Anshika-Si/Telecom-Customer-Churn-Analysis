# Telecom customer churn

Of 7,043 customers in IBM’s fictional telecom sample, 1,869 left (26.54%). The largest concentration of losses was among customers with a month-to-month contract who used fiber and paid by electronic check. They accounted for 789 of all 1,869 losses (42.22%).

## Open the report

Download and extract the whole repository. Open [Telecom_Dashboard.pbip](PowerBI/Telecom_Dashboard.pbip) in Power BI Desktop and select **Home → Refresh**. Keep both folders beside the project file.

On **Executive summary**, choose Month-to-month, Fiber optic and Electronic check. Leave tenure at All. The churn rate should rise to 60.37% (789 of 1,307). **Churn drivers** compares groups by service, payment and monthly charges. **Reasons and segments** shows why people left and how the groups below compare.

| Group | Customer profile | Customers | Left | Churn |
|---|---|---:|---:|---:|
| A | Monthly, fiber, electronic check | 1,307 | 789 | 60.37% |
| B | Monthly, fiber, other payment | 821 | 373 | 45.43% |
| C | Monthly, DSL or no internet | 1,747 | 493 | 28.22% |
| D | One-year contract | 1,473 | 166 | 11.27% |
| E | Two-year contract | 1,695 | 48 | 2.83% |

The gap between A and B is worth investigating. Tenure and pricing could also explain it. A support call for similar active customers is one idea to test. No campaign results are available.

## Check the numbers

[analysis.ipynb](analysis.ipynb) uses Customers.csv. [segments.sql](segments.sql) assigns one group per customer, joins suggested actions and ranks the groups. To run it from this folder with PostgreSQL, use `psql -d YOUR_DATABASE -f run_postgres.sql`.

[reproduce.py](reproduce.py) prepares the 33-column source, checks customer IDs and handles 11 blank total charges. To regenerate the reduced CSV, install the packages in requirements.txt and run `python reproduce.py path/to/telco_customer_churn.csv`. The report has its own embedded copy of the reduced data.

## Source

Based on [chaharminator’s churn project and raw CSV](https://github.com/chaharminator/customer-churn-analysis) using the [IBM Telco sample](https://community.ibm.com/community/user/blogs/steven-macko/2019/07/11/telco-customer-churn-1113). This AI-assisted reproduction adds the five groups, SQL checks and a rebuilt Power BI report.
