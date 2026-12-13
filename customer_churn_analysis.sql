-- ============================================================
-- CUSTOMER CHURN ANALYSIS
-- Database: customer_churn_db
-- Dialect: MySQL 8.0+
-- Dataset: Synthetic telecom customer data (20 customers)
-- Churn definition: churn_status = 'Churned'
-- ============================================================

DROP DATABASE IF EXISTS customer_churn_db;
CREATE DATABASE customer_churn_db;
USE customer_churn_db;

-- 1. TABLES
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL,
    gender VARCHAR(20),
    age TINYINT,
    city VARCHAR(50),
    signup_date DATE NOT NULL
);

CREATE TABLE plans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(40) NOT NULL,
    monthly_price DECIMAL(8,2) NOT NULL
);

CREATE TABLE subscriptions (
    subscription_id INT PRIMARY KEY,
    customer_id INT NOT NULL UNIQUE,
    plan_id INT NOT NULL,
    contract_type VARCHAR(20) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    monthly_charges DECIMAL(8,2) NOT NULL,
    total_charges DECIMAL(10,2) NOT NULL,
    churn_status ENUM('Active', 'Churned') NOT NULL,
    churn_date DATE NULL,
    CONSTRAINT fk_sub_customer FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    CONSTRAINT fk_sub_plan FOREIGN KEY (plan_id)
        REFERENCES plans(plan_id),
    CONSTRAINT chk_churn_date CHECK (
        (churn_status = 'Churned' AND churn_date IS NOT NULL)
        OR (churn_status = 'Active' AND churn_date IS NULL)
    )
);

CREATE TABLE usage_metrics (
    usage_id INT PRIMARY KEY,
    customer_id INT NOT NULL UNIQUE,
    monthly_data_gb DECIMAL(7,2) NOT NULL,
    monthly_calls INT NOT NULL,
    monthly_sms INT NOT NULL,
    CONSTRAINT fk_usage_customer FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE support_tickets (
    ticket_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    issue_type VARCHAR(40) NOT NULL,
    resolution_status ENUM('Resolved', 'Pending', 'Escalated') NOT NULL,
    created_date DATE NOT NULL,
    CONSTRAINT fk_ticket_customer FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- 2. SAMPLE DATA
INSERT INTO plans VALUES
(1, 'Basic', 399.00),
(2, 'Standard', 699.00),
(3, 'Premium', 999.00);

INSERT INTO customers VALUES
(101, 'Aarav Sharma', 'Male', 24, 'Pune', '2024-01-10'),
(102, 'Diya Patil', 'Female', 31, 'Mumbai', '2023-06-15'),
(103, 'Rohan Mehta', 'Male', 42, 'Nagpur', '2022-11-20'),
(104, 'Ananya Joshi', 'Female', 28, 'Pune', '2024-03-05'),
(105, 'Ishaan Gupta', 'Male', 35, 'Nashik', '2023-02-12'),
(106, 'Saanvi Desai', 'Female', 22, 'Mumbai', '2024-05-18'),
(107, 'Kabir Shah', 'Male', 51, 'Nagpur', '2021-08-09'),
(108, 'Meera Kulkarni', 'Female', 39, 'Pune', '2022-04-25'),
(109, 'Vivaan Rao', 'Male', 29, 'Thane', '2023-09-11'),
(110, 'Aditi Nair', 'Female', 46, 'Mumbai', '2021-12-01'),
(111, 'Arjun Singh', 'Male', 26, 'Pune', '2024-02-14'),
(112, 'Ira Khan', 'Female', 33, 'Nagpur', '2023-04-07'),
(113, 'Reyansh Verma', 'Male', 57, 'Nashik', '2020-10-30'),
(114, 'Myra Pawar', 'Female', 27, 'Thane', '2024-06-02'),
(115, 'Advik Rao', 'Male', 44, 'Mumbai', '2022-07-19'),
(116, 'Sara Fernandes', 'Female', 36, 'Pune', '2022-01-22'),
(117, 'Atharv Jadhav', 'Male', 30, 'Nagpur', '2023-12-03'),
(118, 'Kiara Shah', 'Female', 49, 'Nashik', '2021-05-16'),
(119, 'Dhruv Malhotra', 'Male', 23, 'Thane', '2024-04-09'),
(120, 'Tara Iyer', 'Female', 41, 'Mumbai', '2022-09-27');

-- total_charges are illustrative lifetime amounts, not a billing ledger.
INSERT INTO subscriptions VALUES
(1001, 101, 1, 'Monthly', 'Electronic Check', 429.00, 1287.00, 'Churned', '2024-10-10'),
(1002, 102, 3, 'Two Year', 'Credit Card', 999.00, 11988.00, 'Active', NULL),
(1003, 103, 2, 'One Year', 'Bank Transfer', 699.00, 16776.00, 'Active', NULL),
(1004, 104, 1, 'Monthly', 'Electronic Check', 449.00, 898.00, 'Churned', '2024-09-05'),
(1005, 105, 2, 'Monthly', 'Mailed Check', 729.00, 2187.00, 'Churned', '2024-08-12'),
(1006, 106, 3, 'Two Year', 'Credit Card', 999.00, 6993.00, 'Active', NULL),
(1007, 107, 2, 'One Year', 'Bank Transfer', 699.00, 25164.00, 'Active', NULL),
(1008, 108, 3, 'Monthly', 'Electronic Check', 1049.00, 3147.00, 'Churned', '2024-11-02'),
(1009, 109, 1, 'Monthly', 'Mailed Check', 429.00, 1716.00, 'Churned', '2024-12-11'),
(1010, 110, 3, 'Two Year', 'Credit Card', 999.00, 29970.00, 'Active', NULL),
(1011, 111, 2, 'Monthly', 'Electronic Check', 749.00, 1498.00, 'Churned', '2024-07-20'),
(1012, 112, 1, 'One Year', 'Bank Transfer', 399.00, 9576.00, 'Active', NULL),
(1013, 113, 3, 'Two Year', 'Credit Card', 999.00, 47952.00, 'Active', NULL),
(1014, 114, 1, 'Monthly', 'Electronic Check', 449.00, 898.00, 'Churned', '2024-10-18'),
(1015, 115, 2, 'One Year', 'Bank Transfer', 699.00, 16776.00, 'Active', NULL),
(1016, 116, 3, 'Monthly', 'Mailed Check', 1029.00, 3087.00, 'Churned', '2024-06-30'),
(1017, 117, 2, 'One Year', 'Credit Card', 699.00, 10485.00, 'Active', NULL),
(1018, 118, 1, 'Monthly', 'Electronic Check', 429.00, 1287.00, 'Churned', '2024-11-21'),
(1019, 119, 1, 'Monthly', 'Mailed Check', 429.00, 858.00, 'Churned', '2024-08-30'),
(1020, 120, 3, 'Two Year', 'Bank Transfer', 999.00, 35964.00, 'Active', NULL);

INSERT INTO usage_metrics VALUES
(1, 101, 8.5, 120, 45),
(2, 102, 42.0, 310, 180),
(3, 103, 28.0, 260, 130),
(4, 104, 6.0, 90, 30),
(5, 105, 12.0, 140, 60),
(6, 106, 55.0, 390, 240),
(7, 107, 31.0, 280, 160),
(8, 108, 10.0, 110, 55),
(9, 109, 7.5, 95, 35),
(10, 110, 48.0, 350, 210),
(11, 111, 9.0, 105, 40),
(12, 112, 22.0, 210, 100),
(13, 113, 60.0, 420, 260),
(14, 114, 5.5, 80, 25),
(15, 115, 34.0, 290, 150),
(16, 116, 11.0, 125, 50),
(17, 117, 26.0, 230, 115),
(18, 118, 8.0, 100, 38),
(19, 119, 6.5, 85, 28),
(20, 120, 46.0, 330, 200);

INSERT INTO support_tickets VALUES
(1, 101, 'Network', 'Escalated', '2024-09-12'),
(2, 101, 'Billing', 'Resolved', '2024-09-20'),
(3, 102, 'Billing', 'Resolved', '2024-03-10'),
(4, 103, 'Network', 'Resolved', '2024-02-14'),
(5, 104, 'Network', 'Pending', '2024-08-22'),
(6, 104, 'Billing', 'Escalated', '2024-08-29'),
(7, 105, 'Service', 'Pending', '2024-07-30'),
(8, 106, 'Billing', 'Resolved', '2024-10-01'),
(9, 107, 'Technical', 'Resolved', '2024-04-18'),
(10, 108, 'Network', 'Escalated', '2024-10-15'),
(11, 108, 'Technical', 'Pending', '2024-10-20'),
(12, 109, 'Network', 'Escalated', '2024-11-25'),
(13, 110, 'Billing', 'Resolved', '2024-05-11'),
(14, 111, 'Service', 'Pending', '2024-07-10'),
(15, 111, 'Network', 'Escalated', '2024-07-15'),
(16, 112, 'Billing', 'Resolved', '2024-06-12'),
(17, 113, 'Technical', 'Resolved', '2024-01-08'),
(18, 114, 'Network', 'Pending', '2024-09-02'),
(19, 114, 'Service', 'Escalated', '2024-09-07'),
(20, 115, 'Billing', 'Resolved', '2024-03-22'),
(21, 116, 'Network', 'Escalated', '2024-06-15'),
(22, 117, 'Technical', 'Resolved', '2024-08-03'),
(23, 118, 'Network', 'Pending', '2024-11-10'),
(24, 119, 'Service', 'Escalated', '2024-08-20'),
(25, 120, 'Billing', 'Resolved', '2024-04-14');

-- ============================================================
-- 3. DATA VALIDATION / BASIC EXPLORATION
-- ============================================================

-- Row counts
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL
SELECT 'plans', COUNT(*) FROM plans
UNION ALL
SELECT 'subscriptions', COUNT(*) FROM subscriptions
UNION ALL
SELECT 'usage_metrics', COUNT(*) FROM usage_metrics
UNION ALL
SELECT 'support_tickets', COUNT(*) FROM support_tickets;

-- Check for missing values in important customer fields
SELECT
    SUM(customer_name IS NULL) AS missing_names,
    SUM(gender IS NULL) AS missing_gender,
    SUM(age IS NULL) AS missing_age,
    SUM(city IS NULL) AS missing_city
FROM customers;

-- Check duplicate customer IDs (should return no rows)
SELECT customer_id, COUNT(*) AS occurrences
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Inspect the joined customer-level dataset
SELECT
    c.customer_id, c.customer_name, c.age, c.city, c.signup_date,
    p.plan_name, s.contract_type, s.payment_method,
    s.monthly_charges, s.total_charges, s.churn_status, s.churn_date,
    u.monthly_data_gb, u.monthly_calls, u.monthly_sms
FROM customers c
JOIN subscriptions s ON c.customer_id = s.customer_id
JOIN plans p ON s.plan_id = p.plan_id
JOIN usage_metrics u ON c.customer_id = u.customer_id
ORDER BY c.customer_id;

-- ============================================================
-- 4. EDA: CUSTOMER CHURN
-- ============================================================

-- Q1. Overall customers, churned customers, active customers, churn rate
SELECT
    COUNT(*) AS total_customers,
    SUM(churn_status = 'Churned') AS churned_customers,
    SUM(churn_status = 'Active') AS active_customers,
    ROUND(100.0 * SUM(churn_status = 'Churned') / COUNT(*), 2)
        AS churn_rate_pct
FROM subscriptions;

-- Q2. Churn rate by contract type
SELECT
    contract_type,
    COUNT(*) AS total_customers,
    SUM(churn_status = 'Churned') AS churned_customers,
    ROUND(100.0 * SUM(churn_status = 'Churned') / COUNT(*), 2)
        AS churn_rate_pct
FROM subscriptions
GROUP BY contract_type
ORDER BY churn_rate_pct DESC;

-- Q3. Churn rate by subscription plan
SELECT
    p.plan_name,
    COUNT(*) AS total_customers,
    SUM(s.churn_status = 'Churned') AS churned_customers,
    ROUND(100.0 * SUM(s.churn_status = 'Churned') / COUNT(*), 2)
        AS churn_rate_pct
FROM subscriptions s
JOIN plans p ON s.plan_id = p.plan_id
GROUP BY p.plan_id, p.plan_name
ORDER BY churn_rate_pct DESC;

-- Q4. Churn rate by payment method
SELECT
    payment_method,
    COUNT(*) AS total_customers,
    SUM(churn_status = 'Churned') AS churned_customers,
    ROUND(100.0 * SUM(churn_status = 'Churned') / COUNT(*), 2)
        AS churn_rate_pct
FROM subscriptions
GROUP BY payment_method
ORDER BY churn_rate_pct DESC;

-- Q5. Churn rate by age group
SELECT
    CASE
        WHEN c.age < 25 THEN 'Under 25'
        WHEN c.age BETWEEN 25 AND 34 THEN '25-34'
        WHEN c.age BETWEEN 35 AND 44 THEN '35-44'
        WHEN c.age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55+'
    END AS age_group,
    COUNT(*) AS total_customers,
    SUM(s.churn_status = 'Churned') AS churned_customers,
    ROUND(100.0 * SUM(s.churn_status = 'Churned') / COUNT(*), 2)
        AS churn_rate_pct
FROM customers c
JOIN subscriptions s ON c.customer_id = s.customer_id
GROUP BY age_group
ORDER BY churn_rate_pct DESC;

-- Q6. Average monthly charges: churned vs active
SELECT
    churn_status,
    COUNT(*) AS customers,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges,
    ROUND(AVG(total_charges), 2) AS avg_total_charges
FROM subscriptions
GROUP BY churn_status;

-- Q7. Does usage differ between churned and active customers?
SELECT
    s.churn_status,
    COUNT(*) AS customers,
    ROUND(AVG(u.monthly_data_gb), 2) AS avg_data_gb,
    ROUND(AVG(u.monthly_calls), 2) AS avg_monthly_calls,
    ROUND(AVG(u.monthly_sms), 2) AS avg_monthly_sms
FROM subscriptions s
JOIN usage_metrics u ON s.customer_id = u.customer_id
GROUP BY s.churn_status;

-- Q8. Are support tickets associated with churn?
-- LEFT JOIN retains customers who have no support tickets.
SELECT
    s.churn_status,
    COUNT(DISTINCT c.customer_id) AS customers,
    ROUND(AVG(COALESCE(t.ticket_count, 0)), 2) AS avg_tickets_per_customer
FROM customers c
JOIN subscriptions s ON c.customer_id = s.customer_id
LEFT JOIN (
    SELECT customer_id, COUNT(*) AS ticket_count
    FROM support_tickets
    GROUP BY customer_id
) t ON c.customer_id = t.customer_id
GROUP BY s.churn_status;

-- Q9. Churn rate by support-ticket volume
SELECT
    CASE
        WHEN COALESCE(t.ticket_count, 0) = 0 THEN '0 tickets'
        WHEN t.ticket_count = 1 THEN '1 ticket'
        ELSE '2+ tickets'
    END AS ticket_group,
    COUNT(*) AS customers,
    SUM(s.churn_status = 'Churned') AS churned_customers,
    ROUND(100.0 * SUM(s.churn_status = 'Churned') / COUNT(*), 2)
        AS churn_rate_pct
FROM subscriptions s
LEFT JOIN (
    SELECT customer_id, COUNT(*) AS ticket_count
    FROM support_tickets
    GROUP BY customer_id
) t ON s.customer_id = t.customer_id
GROUP BY ticket_group
ORDER BY churn_rate_pct DESC;

-- Q10. Churned customers with unresolved or escalated tickets
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    s.churn_date,
    COUNT(t.ticket_id) AS unresolved_or_escalated_tickets
FROM customers c
JOIN subscriptions s ON c.customer_id = s.customer_id
JOIN support_tickets t ON c.customer_id = t.customer_id
WHERE s.churn_status = 'Churned'
  AND t.resolution_status IN ('Pending', 'Escalated')
GROUP BY c.customer_id, c.customer_name, c.city, s.churn_date
ORDER BY unresolved_or_escalated_tickets DESC, s.churn_date;

-- Q11. Monthly churn counts (based on recorded churn_date)
SELECT
    DATE_FORMAT(churn_date, '%Y-%m') AS churn_month,
    COUNT(*) AS churned_customers
FROM subscriptions
WHERE churn_status = 'Churned'
GROUP BY DATE_FORMAT(churn_date, '%Y-%m')
ORDER BY churn_month;

-- Q12. Cities with the highest churn rate
SELECT
    c.city,
    COUNT(*) AS total_customers,
    SUM(s.churn_status = 'Churned') AS churned_customers,
    ROUND(100.0 * SUM(s.churn_status = 'Churned') / COUNT(*), 2)
        AS churn_rate_pct
FROM customers c
JOIN subscriptions s ON c.customer_id = s.customer_id
GROUP BY c.city
ORDER BY churn_rate_pct DESC;

-- Q13. Customer-level view for potential retention follow-up
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    p.plan_name,
    s.contract_type,
    s.monthly_charges,
    COALESCE(t.ticket_count, 0) AS support_tickets,
    COALESCE(t.open_or_escalated, 0) AS open_or_escalated_tickets,
    s.churn_status
FROM customers c
JOIN subscriptions s ON c.customer_id = s.customer_id
JOIN plans p ON s.plan_id = p.plan_id
LEFT JOIN (
    SELECT
        customer_id,
        COUNT(*) AS ticket_count,
        SUM(resolution_status IN ('Pending', 'Escalated')) AS open_or_escalated
    FROM support_tickets
    GROUP BY customer_id
) t ON c.customer_id = t.customer_id
WHERE s.churn_status = 'Active'
ORDER BY open_or_escalated_tickets DESC, support_tickets DESC;

-- ============================================================
-- 5. OPTIONAL: CREATE A REUSABLE CUSTOMER-LEVEL VIEW
-- ============================================================
CREATE OR REPLACE VIEW customer_churn_eda AS
SELECT
    c.customer_id,
    c.customer_name,
    c.gender,
    c.age,
    c.city,
    c.signup_date,
    p.plan_name,
    s.contract_type,
    s.payment_method,
    s.monthly_charges,
    s.total_charges,
    s.churn_status,
    s.churn_date,
    u.monthly_data_gb,
    u.monthly_calls,
    u.monthly_sms,
    COALESCE(t.ticket_count, 0) AS ticket_count,
    COALESCE(t.open_or_escalated, 0) AS open_or_escalated_tickets
FROM customers c
JOIN subscriptions s ON c.customer_id = s.customer_id
JOIN plans p ON s.plan_id = p.plan_id
JOIN usage_metrics u ON c.customer_id = u.customer_id
LEFT JOIN (
    SELECT
        customer_id,
        COUNT(*) AS ticket_count,
        SUM(resolution_status IN ('Pending', 'Escalated')) AS open_or_escalated
    FROM support_tickets
    GROUP BY customer_id
) t ON c.customer_id = t.customer_id;

-- Example: query the reusable view
SELECT * FROM customer_churn_eda;
