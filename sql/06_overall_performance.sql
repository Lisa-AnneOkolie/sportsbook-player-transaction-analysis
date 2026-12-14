
-- =========================================
-- PROJECT: SPORTSBOOK PLAYER & TRANSACTION ANALYSIS
-- SECTION 6: OVERALL PERFORMANCE SUMMARY
-- QUESTION 25
-- DATABASE: PostgreSQL
-- =========================================


-- Q25. What are the overall sportsbook activity metrics?

SELECT
    (SELECT COUNT(*)
     FROM customers) AS total_customers,

    (SELECT COUNT(*)
     FROM bets) AS total_bets,

    (SELECT ROUND(SUM(stake), 2)
     FROM bets) AS total_betting_stakes,

    (SELECT COUNT(*)
     FROM deposits
     WHERE status = 'Successful') AS successful_deposits,

    (SELECT ROUND(SUM(amount), 2)
     FROM deposits
     WHERE status = 'Successful') AS successful_deposit_value,

    (SELECT COUNT(*)
     FROM payouts
     WHERE payout_status = 'Successful') AS successful_payouts,

    (SELECT ROUND(SUM(payout_amount), 2)
     FROM payouts
     WHERE payout_status = 'Successful') AS successful_payout_value;
