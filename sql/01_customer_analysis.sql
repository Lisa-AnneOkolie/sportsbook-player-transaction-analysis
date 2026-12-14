
-- =========================================
-- PROJECT: SPORTSBOOK PLAYER & TRANSACTION ANALYSIS
-- SECTION 1: CUSTOMER ANALYSIS
-- QUESTIONS 1-5
-- DATABASE: PostgreSQL
-- =========================================


-- Q1. How many customers are in the database?

SELECT COUNT(*) AS total_customers
FROM customers;


-- Q2. How many customers are registered in each state?

SELECT
    state,
    COUNT(*) AS total_customers
FROM customers
GROUP BY state
ORDER BY total_customers DESC;


-- Q3. What is the gender distribution of customers?

SELECT
    gender,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customers),
        1
    ) AS percentage
FROM customers
GROUP BY gender
ORDER BY total_customers DESC;


-- Q4. What is the age distribution of customers?

SELECT
    CASE
        WHEN age BETWEEN 18 AND 24 THEN '18-24'
        WHEN age BETWEEN 25 AND 34 THEN '25-34'
        WHEN age BETWEEN 35 AND 44 THEN '35-44'
        WHEN age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55+'
    END AS age_group,
    COUNT(*) AS total_customers
FROM customers
GROUP BY age_group
ORDER BY MIN(age);


-- Q5. What is the average, youngest and oldest customer age?

SELECT
    ROUND(AVG(age), 1) AS average_age,
    MIN(age) AS youngest_customer,
    MAX(age) AS oldest_customer
FROM customers;
