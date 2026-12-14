
-- =========================================
-- PROJECT: SPORTSBOOK PLAYER & TRANSACTION ANALYSIS
-- SECTION 5: CUSTOMER VALUE ANALYSIS
-- QUESTIONS 22-24
-- DATABASE: PostgreSQL
-- =========================================


-- Q22. Which customers have the highest successful deposits
-- compared with their successful payouts?

WITH customer_deposits AS (
    SELECT
        customer_id,
        SUM(amount) AS total_deposits
    FROM deposits
    WHERE status = 'Successful'
    GROUP BY customer_id
),
customer_payouts AS (
    SELECT
        customer_id,
        SUM(payout_amount) AS total_payouts
    FROM payouts
    WHERE payout_status = 'Successful'
    GROUP BY customer_id
)
SELECT
    c.customer_id,
    ROUND(COALESCE(d.total_deposits, 0), 2) AS total_deposits,
    ROUND(COALESCE(p.total_payouts, 0), 2) AS total_payouts,
    ROUND(
        COALESCE(d.total_deposits, 0) -
        COALESCE(p.total_payouts, 0), 2
    ) AS deposit_payout_difference
FROM customers c
LEFT JOIN customer_deposits d
    ON c.customer_id = d.customer_id
LEFT JOIN customer_payouts p
    ON c.customer_id = p.customer_id
ORDER BY deposit_payout_difference DESC
LIMIT 10;


-- Q23. Which customers have the highest payout-to-deposit ratio?

WITH customer_deposits AS (
    SELECT
        customer_id,
        SUM(amount) AS total_deposits
    FROM deposits
    WHERE status = 'Successful'
    GROUP BY customer_id
),
customer_payouts AS (
    SELECT
        customer_id,
        SUM(payout_amount) AS total_payouts
    FROM payouts
    WHERE payout_status = 'Successful'
    GROUP BY customer_id
)
SELECT
    c.customer_id,
    ROUND(d.total_deposits, 2) AS total_deposits,
    ROUND(COALESCE(p.total_payouts, 0), 2) AS total_payouts,
    ROUND(
        COALESCE(p.total_payouts, 0) * 100.0 /
        NULLIF(d.total_deposits, 0), 2
    ) AS payout_to_deposit_ratio
FROM customers c
JOIN customer_deposits d
    ON c.customer_id = d.customer_id
LEFT JOIN customer_payouts p
    ON c.customer_id = p.customer_id
ORDER BY payout_to_deposit_ratio DESC
LIMIT 10;


-- Q24. Which customers have the highest betting stakes
-- relative to their successful deposits?

WITH customer_deposits AS (
    SELECT
        customer_id,
        SUM(amount) AS total_deposits
    FROM deposits
    WHERE status = 'Successful'
    GROUP BY customer_id
),
customer_bets AS (
    SELECT
        customer_id,
        SUM(stake) AS total_stakes
    FROM bets
    GROUP BY customer_id
)
SELECT
    c.customer_id,
    ROUND(d.total_deposits, 2) AS total_deposits,
    ROUND(COALESCE(b.total_stakes, 0), 2) AS total_stakes,
    ROUND(
        COALESCE(b.total_stakes, 0) * 100.0 /
        NULLIF(d.total_deposits, 0), 2
    ) AS stakes_to_deposit_ratio
FROM customers c
JOIN customer_deposits d
    ON c.customer_id = d.customer_id
LEFT JOIN customer_bets b
    ON c.customer_id = b.customer_id
ORDER BY stakes_to_deposit_ratio DESC
LIMIT 10;
