# Customer Churn Analysis

## Project Overview

This project analyzes customer churn for a telecom company using the IBM Telco Customer Churn dataset. The goal is to identify key churn drivers, understand high-risk customer segments, and provide business recommendations to improve customer retention.

The project follows an end-to-end data analyst workflow:

1. Data preparation
2. SQL analysis using PostgreSQL
3. Python data cleaning and exploratory data analysis
4. Power BI dashboard creation
5. Business insights and recommendations

---

## Business Problem

Customer churn occurs when customers stop using a company’s services. High churn can reduce revenue and increase customer acquisition costs.

The business objective of this project is to answer:

- What is the overall churn rate?
- Which customer groups churn the most?
- Which services, contract types, and payment methods are associated with churn?
- What are the most common churn reasons?
- Which customer segment should be prioritized for retention?

---

## Tools Used

- PostgreSQL
- SQL
- Python
- Pandas
- Matplotlib
- Power BI
- Git
- GitHub
- VS Code

---

## Dataset

Dataset: IBM Telco Customer Churn Dataset

The dataset contains 7,043 customer records and 33 columns, including:

- Customer demographics
- Contract type
- Internet service
- Payment method
- Monthly charges
- Total charges
- Churn label
- Churn score
- Customer lifetime value
- Churn reason

Target variable:

- `churn_label`
  - `Yes` = customer churned
  - `No` = customer stayed

---

## Key Metrics

| Metric | Value |
|---|---:|
| Total Customers | 7,043 |
| Churned Customers | 1,869 |
| Churn Rate | 26.54% |
| Average Monthly Charges | 64.76 |
| Average CLTV | 4,400 |
| Average Churn Score | 58.70 |

---

## Key Insights

### 1. Overall Churn Rate

The overall churn rate is **26.54%**, meaning approximately one in four customers left the company.

### 2. Contract Type

Month-to-month customers have the highest churn rate at **42.71%**, compared to **11.27%** for one-year contracts and **2.83%** for two-year contracts.

### 3. Internet Service

Fiber optic customers have the highest churn rate at **41.89%**, compared to **18.96%** for DSL customers and **7.40%** for customers with no internet service.

### 4. Payment Method

Customers using electronic check have the highest churn rate at **45.29%**, making them a high-risk customer group.

### 5. Tenure

Customers in their first 12 months have the highest churn rate at **47.44%**. This suggests the first year is a critical retention period.

### 6. Monthly Charges

High monthly charge customers have the highest churn rate at **35.48%**, suggesting price or value perception may influence churn.

### 7. High-Risk Segment

The highest-risk customer segment is:

**Month-to-month contract + Fiber optic internet + Electronic check payment**

This segment has:

| Metric | Value |
|---|---:|
| Total Customers | 1,307 |
| Churned Customers | 789 |
| Churn Rate | 60.37% |

This churn rate is more than double the overall churn rate.

### 8. Top Churn Reasons

The most common churn reasons are related to:

- Customer support experience
- Competitor offers
- Network reliability
- Product dissatisfaction
- Price/value concerns

The top churn reason is **attitude of support person**.

---

## Power BI Dashboard

### Executive Summary

![Executive Summary](images/executive_summary.png)

### Churn Drivers

![Churn Drivers](images/churn_drivers.png)

### Churn Reasons & High-Risk Segments

![Churn Reasons & Segments](images/churn_reasons_segments.png)

---

## Business Recommendations

1. **Target month-to-month customers**
   - Encourage customers to move to annual or two-year contracts through discounts, loyalty rewards, or bundled offers.

2. **Improve first-year retention**
   - Focus on onboarding, first 90-day support, and proactive check-ins for new customers.

3. **Investigate fiber optic churn**
   - Review pricing, service reliability, and customer satisfaction for fiber optic customers.

4. **Reduce electronic check churn**
   - Encourage automatic payment methods such as bank transfer or credit card through incentives.

5. **Prioritize high-risk customers**
   - Focus retention campaigns on customers with month-to-month contracts, fiber optic internet, and electronic check payments.

6. **Improve customer support quality**
   - Since support attitude is the top churn reason, invest in support training and service quality monitoring.

7. **Monitor competitor pressure**
   - Competitor offers, download speeds, data, and devices are major churn reasons, so pricing and product competitiveness should be reviewed.

---

## Project Structure

```text
Customer-Churn-Analysis/
│
├── data/
│   ├── telco_customer_churn.csv
│   └── telco_customer_churn_cleaned.csv
│
├── sql/
│   ├── 01_data_validation.sql
│   ├── 02_churn_analysis.sql
│   └── 03_customer_segments.sql
│
├── notebooks/
│   ├── 01_data_cleaning.ipynb
│   └── 02_eda_churn_analysis.ipynb
│
├── dashboard/
│   └── churn_dashboard.pbix
│
├── images/
│   ├── executive_summary.png
│   ├── churn_drivers.png
│   └── churn_reasons_segments.png
│
├── README.md
└── .gitignore