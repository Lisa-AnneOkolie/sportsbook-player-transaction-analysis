
-- =========================================
-- PROJECT: SPORTSBOOK PLAYER & TRANSACTION ANALYSIS
-- SECTION 2: DEPOSIT ANALYSIS
-- QUESTIONS 6-10
-- DATABASE: PostgreSQL
-- =========================================


-- Q6. What is the total number and value of all deposits?

SELECT
    COUNT(*) AS total_deposits,
    ROUND(SUM(amount), 2) AS total_deposit_value,
    ROUND(AVG(amount), 2) AS average_deposit
FROM deposits;


-- Q7. What is the number and value of deposits by status?

SELECT
    status,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_amount,
    ROUND(AVG(amount), 2) AS average_amount
FROM deposits
GROUP BY status
ORDER BY total_transactions DESC;


-- Q8. Which payment methods are used most for successful deposits?

SELECT
    payment_method,
    COUNT(*) AS successful_deposits,
    ROUND(SUM(amount), 2) AS total_amount,
    ROUND(AVG(amount), 2) AS average_amount
FROM deposits
WHERE status = 'Successful'
GROUP BY payment_method
ORDER BY total_amount DESC;


-- Q9. Who are the top 10 customers by successful deposit value?

SELECT
    c.customer_id,
    c.state,
    COUNT(d.deposit_id) AS deposit_count,
    ROUND(SUM(d.amount), 2) AS total_deposits
FROM customers c
JOIN deposits d
    ON c.customer_id = d.customer_id
WHERE d.status = 'Successful'
GROUP BY c.customer_id, c.state
ORDER BY total_deposits DESC
LIMIT 10;


-- Q10. What is the monthly trend in successful deposits?

SELECT
    TO_CHAR(deposit_date, 'YYYY-MM') AS deposit_month,
    COUNT(*) AS total_deposits,
    ROUND(SUM(amount), 2) AS total_deposit_value
FROM deposits
WHERE status = 'Successful'
GROUP BY TO_CHAR(deposit_date, 'YYYY-MM')
ORDER BY deposit_month;
