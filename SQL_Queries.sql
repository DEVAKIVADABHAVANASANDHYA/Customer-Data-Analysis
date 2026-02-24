-- =====================================================
-- Customer Data Analysis Project
-- Internship: Datamites - Data Analytics
-- Project ID: PTID-CDA-JAN 26-1168
-- Author: Bhavana Sandhya Devakivada
-- Tool Used: MySQL
-- =====================================================


-- -----------------------------------------------------
-- 1. View Complete Customer Dataset
-- -----------------------------------------------------
SELECT *
FROM project_customer_segmentation.customer;


-- -----------------------------------------------------
-- 2. Revenue Calculation Per Transaction
-- -----------------------------------------------------
SELECT 
    quantity,
    price,
    (quantity * price) AS revenue
FROM customer;


-- -----------------------------------------------------
-- 3. Gender-wise Product Purchase Distribution
-- -----------------------------------------------------
SELECT 
    gender,
    SUM(quantity) AS total_products
FROM customer
GROUP BY gender;


-- -----------------------------------------------------
-- 4. Gender-wise Revenue Contribution
-- -----------------------------------------------------
SELECT 
    gender,
    ROUND(SUM(quantity * price), 2) AS total_revenue
FROM customer
GROUP BY gender;


-- -----------------------------------------------------
-- 5. Category-wise Purchase Distribution by Gender
-- -----------------------------------------------------
SELECT 
    category,
    gender,
    SUM(quantity) AS total_products
FROM customer
GROUP BY category, gender
ORDER BY category;


-- -----------------------------------------------------
-- 6. Create Age Group Classification
-- -----------------------------------------------------
SELECT *,
    CASE
        WHEN age < 18 THEN 'Teen'
        WHEN age BETWEEN 18 AND 25 THEN 'Young Adult'
        WHEN age BETWEEN 26 AND 35 THEN 'Adult'
        WHEN age BETWEEN 36 AND 45 THEN 'Mid Age'
        WHEN age BETWEEN 46 AND 60 THEN 'Senior'
        ELSE 'Elder'
    END AS age_group
FROM customer;


-- -----------------------------------------------------
-- 7. Age Group-wise Product Distribution
-- -----------------------------------------------------
SELECT
    CASE
        WHEN age < 18 THEN 'Teen'
        WHEN age BETWEEN 18 AND 25 THEN 'Young Adult'
        WHEN age BETWEEN 26 AND 35 THEN 'Adult'
        WHEN age BETWEEN 36 AND 45 THEN 'Mid Age'
        WHEN age BETWEEN 46 AND 60 THEN 'Senior'
        ELSE 'Elder'
    END AS age_group,
    SUM(quantity) AS total_products
FROM customer
GROUP BY age_group;


-- -----------------------------------------------------
-- 8. Age Group-wise Revenue Analysis
-- -----------------------------------------------------
SELECT
    CASE
        WHEN age < 18 THEN 'Teen'
        WHEN age BETWEEN 18 AND 25 THEN 'Young Adult'
        WHEN age BETWEEN 26 AND 35 THEN 'Adult'
        WHEN age BETWEEN 36 AND 45 THEN 'Mid Age'
        WHEN age BETWEEN 46 AND 60 THEN 'Senior'
        ELSE 'Elder'
    END AS age_group,
    ROUND(SUM(quantity * price), 2) AS total_revenue
FROM customer
GROUP BY age_group;


-- -----------------------------------------------------
-- 9. Category-wise Distribution Across Age Groups
-- -----------------------------------------------------
SELECT
    CASE
        WHEN age < 18 THEN 'Teen'
        WHEN age BETWEEN 18 AND 25 THEN 'Young Adult'
        WHEN age BETWEEN 26 AND 35 THEN 'Adult'
        WHEN age BETWEEN 36 AND 45 THEN 'Mid Age'
        WHEN age BETWEEN 46 AND 60 THEN 'Senior'
        ELSE 'Elder'
    END AS age_group,
    category,
    SUM(quantity) AS total_products
FROM customer
GROUP BY age_group, category
ORDER BY age_group;


-- -----------------------------------------------------
-- 10. Payment Method-wise Transaction Count
-- -----------------------------------------------------
SELECT 
    payment_method,
    COUNT(*) AS total_transactions
FROM customer
GROUP BY payment_method;


-- -----------------------------------------------------
-- 11. Payment Method-wise Revenue Contribution
-- -----------------------------------------------------
SELECT 
    payment_method,
    ROUND(SUM(quantity * price), 2) AS total_revenue
FROM customer
GROUP BY payment_method;


-- -----------------------------------------------------
-- 12. Overall Business KPIs
-- -----------------------------------------------------
SELECT 
    COUNT(DISTINCT invoice_no) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(SUM(quantity * price), 2) AS total_revenue,
    ROUND(
        SUM(quantity * price) / COUNT(DISTINCT invoice_no), 
        2
    ) AS average_order_value
FROM customer;
