
-- =========================================
-- PROJECT: SPORTSBOOK PLAYER & TRANSACTION ANALYSIS
-- SECTION 3: BETTING ANALYSIS
-- QUESTIONS 11-17
-- DATABASE: PostgreSQL
-- =========================================


-- Q11. What is the total betting activity?

SELECT
    COUNT(*) AS total_bets,
    ROUND(SUM(stake), 2) AS total_stakes,
    ROUND(AVG(stake), 2) AS average_stake,
    ROUND(AVG(odds), 2) AS average_odds
FROM bets;


-- Q12. How many bets fall into each betting status?

SELECT
    bet_status,
    COUNT(*) AS total_bets,
    ROUND(SUM(stake), 2) AS total_stakes
FROM bets
GROUP BY bet_status
ORDER BY total_bets DESC;


-- Q13. Which sports attract the most betting activity?

SELECT
    sport,
    COUNT(*) AS total_bets,
    ROUND(SUM(stake), 2) AS total_stakes,
    ROUND(AVG(stake), 2) AS average_stake
FROM bets
GROUP BY sport
ORDER BY total_bets DESC;


-- Q14. Which leagues attract the most betting activity?

SELECT
    league,
    COUNT(*) AS total_bets,
    ROUND(SUM(stake), 2) AS total_stakes,
    ROUND(AVG(stake), 2) AS average_stake
FROM bets
GROUP BY league
ORDER BY total_bets DESC
LIMIT 10;


-- Q15. Which betting markets are most popular?

SELECT
    market,
    COUNT(*) AS total_bets,
    ROUND(SUM(stake), 2) AS total_stakes,
    ROUND(AVG(stake), 2) AS average_stake
FROM bets
GROUP BY market
ORDER BY total_bets DESC;


-- Q16. Who are the top 10 customers by number of bets?

SELECT
    c.customer_id,
    c.state,
    COUNT(b.bet_id) AS total_bets,
    ROUND(SUM(b.stake), 2) AS total_stakes,
    ROUND(AVG(b.stake), 2) AS average_stake
FROM customers c
JOIN bets b
    ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.state
ORDER BY total_bets DESC, total_stakes DESC
LIMIT 10;


-- Q17. What is the monthly trend in betting activity?

SELECT
    TO_CHAR(bet_date, 'YYYY-MM') AS betting_month,
    COUNT(*) AS total_bets,
    ROUND(SUM(stake), 2) AS total_stakes
FROM bets
GROUP BY TO_CHAR(bet_date, 'YYYY-MM')
ORDER BY betting_month;
