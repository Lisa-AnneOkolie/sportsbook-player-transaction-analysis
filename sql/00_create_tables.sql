
-- Sportsbook Player & Transaction Analysis
-- Database: sportsbook_analysis
-- Tool: PostgreSQL 16

-- 1. Create Customers Table
CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100),
    gender VARCHAR(10),
    age INTEGER,
    state VARCHAR(50),
    registration_date DATE
);

-- 2. Create Deposits Table
CREATE TABLE deposits (
    deposit_id VARCHAR(10) PRIMARY KEY,
    customer_id VARCHAR(10),
    deposit_date DATE,
    amount NUMERIC(12,2),
    payment_method VARCHAR(50),
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 3. Create Bets Table
CREATE TABLE bets (
    bet_id VARCHAR(10) PRIMARY KEY,
    customer_id VARCHAR(10),
    bet_date DATE,
    sport VARCHAR(50),
    league VARCHAR(100),
    market VARCHAR(100),
    stake NUMERIC(12,2),
    odds NUMERIC(10,2),
    bet_status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 4. Create Payouts Table
CREATE TABLE payouts (
    payout_id VARCHAR(10) PRIMARY KEY,
    bet_id VARCHAR(10),
    customer_id VARCHAR(10),
    payout_date DATE,
    payout_amount NUMERIC(12,2),
    payout_status VARCHAR(20),
    FOREIGN KEY (bet_id) REFERENCES bets(bet_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
