
-- =========================================
-- PROJECT: SPORTSBOOK PLAYER & TRANSACTION ANALYSIS
-- SECTION 4: PAYOUT ANALYSIS
-- QUESTIONS 18-21
-- DATABASE: PostgreSQL
-- =========================================


-- Q18. What is the total number and value of payouts?

SELECT
    COUNT(*) AS total_payouts,
    ROUND(SUM(payout_amount), 2) AS total_payout_value,
    ROUND(AVG(payout_amount), 2) AS average_payout,
    MIN(payout_amount) AS minimum_payout,
    MAX(payout_amount) AS maximum_payout
FROM payouts;


-- Q19. What is the number and value of payouts by status?

SELECT
    payout_status,
    COUNT(*) AS total_payouts,
    ROUND(SUM(payout_amount), 2) AS total_amount,
    ROUND(AVG(payout_amount), 2) AS average_amount
FROM payouts
GROUP BY payout_status
ORDER BY total_payouts DESC;


-- Q20. Who are the top 10 customers by successful payout value?

SELECT
    c.customer_id,
    c.state,
    COUNT(p.payout_id) AS payout_count,
    ROUND(SUM(p.payout_amount), 2) AS total_payouts,
    ROUND(AVG(p.payout_amount), 2) AS average_payout
FROM customers c
JOIN payouts p
    ON c.customer_id = p.customer_id
WHERE p.payout_status = 'Successful'
GROUP BY c.customer_id, c.state
ORDER BY total_payouts DESC
LIMIT 10;


-- Q21. What is the monthly trend in successful payouts?

SELECT
    TO_CHAR(payout_date, 'YYYY-MM') AS payout_month,
    COUNT(*) AS total_payouts,
    ROUND(SUM(payout_amount), 2) AS total_payout_value,
    ROUND(AVG(payout_amount), 2) AS average_payout
FROM payouts
WHERE payout_status = 'Successful'
GROUP BY TO_CHAR(payout_date, 'YYYY-MM')
ORDER BY payout_month;
