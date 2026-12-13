# Customer Churn Analysis Using MySQL

## Project Overview

Customer churn is a major challenge for subscription-based businesses. Understanding why customers discontinue their services helps organizations improve customer retention and develop better business strategies.

This project focuses on analyzing customer churn data using **MySQL**. A relational database was designed to store customer information, subscription details, usage metrics, and customer support interactions. SQL queries were then used to perform Exploratory Data Analysis (EDA) and identify patterns associated with customer churn.

## Business Objectives

- Calculate the overall customer churn rate.
- Identify subscription plans with higher customer churn.
- Analyze the relationship between contract types and churn.
- Understand churn patterns across different payment methods.
- Examine customer demographics and usage behaviour.
- Investigate whether customer support interactions are associated with churn.
- Identify active customers who may require retention attention.

## Database Design

The project uses a relational database named `customer_churn_db`, consisting of five tables:

| Table | Description |
|---|---|
| customers | Customer demographic and registration details |
| plans | Available subscription plans and pricing |
| subscriptions | Contract, payment, charges, and churn information |
| usage_metrics | Monthly data, calls, and SMS usage |
| support_tickets | Customer complaints and resolution status |

### Database Relationships

- `customers` → `subscriptions` (One-to-One)
- `plans` → `subscriptions` (One-to-Many)
- `customers` → `usage_metrics` (One-to-One)
- `customers` → `support_tickets` (One-to-Many)

## Tools & Technologies

- **Database:** MySQL 8.0+
- **IDE:** MySQL Workbench
- **Language:** SQL
- **Analysis:** Exploratory Data Analysis (EDA)

## SQL Concepts Used

- Database and table creation
- Primary Keys and Foreign Keys
- INNER JOIN and LEFT JOIN
- Aggregate Functions (COUNT, SUM, AVG)
- GROUP BY and ORDER BY
- CASE WHEN statements
- Subqueries
- Date Functions
- NULL handling using COALESCE
- Views
- Data validation and duplicate checks

## Exploratory Data Analysis

The project investigates the following areas:

1. Overall Customer Churn Rate
2. Churn Analysis by Contract Type
3. Churn Analysis by Subscription Plan
4. Churn Analysis by Payment Method
5. Customer Churn Across Age Groups
6. Average Monthly and Total Charges
7. Usage Pattern Comparison Between Active and Churned Customers
8. Customer Support Tickets and Churn
9. Churn Rate by Support Ticket Volume
10. Churned Customers with Pending or Escalated Tickets
11. Monthly Customer Churn Trends
12. City-wise Customer Churn Analysis
13. Identification of Active Customers Requiring Retention Attention

## Sample Dataset Summary

The project uses a synthetic telecom customer dataset.

| Metric | Value |
|---|---:|
| Total Customers | 20 |
| Churned Customers | 10 |
| Active Customers | 10 |
| Overall Churn Rate | 50% |

**Note:** The dataset is created for SQL practice and portfolio demonstration. These figures do not represent actual telecom industry statistics.

## Project Structure

```text
Customer-Churn-Analysis-Using-MySQL/
│
├── customer_churn_analysis.sql
└── README.md
```

## How to Run the Project

1. Clone or download this repository.
2. Open MySQL Workbench.
3. Connect to your MySQL server.
4. Open `customer_churn_analysis.sql`.
5. Execute the script to create the database, tables, and insert sample records.
6. Run the EDA queries individually to explore customer churn patterns.

## Key Learning Outcomes

- Designed and implemented a relational database.
- Practiced SQL joins across multiple related tables.
- Used aggregate functions to calculate business metrics.
- Performed exploratory analysis using SQL.
- Translated business questions into analytical SQL queries.
- Created a reusable SQL view for customer-level analysis.

## Future Improvements

- Expand the synthetic dataset to include more customers.
- Perform advanced analysis using CTEs and window functions.
- Connect MySQL to Power BI for interactive churn dashboards.
- Develop customer retention recommendations based on analytical findings.

---

**Author:** Rameshwari Radke

**Project:** Customer Churn Analysis Using MySQL
