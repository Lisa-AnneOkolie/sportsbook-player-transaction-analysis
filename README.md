# Sportsbook Player & Transaction Analysis

## Project Overview

An end-to-end SQL data analysis project exploring fictional sportsbook customer, deposit, betting and payout data using PostgreSQL.

The project investigates customer demographics, payment behaviour, betting trends, payout performance and customer transaction patterns through 25 business questions.

## Objectives

- Analyse customer demographics and distribution.
- Investigate deposit volumes, values and payment methods.
- Identify popular sports, leagues and betting markets.
- Examine betting activity and outcomes.
- Analyse payout performance and monthly trends.
- Compare customer deposit, betting and payout activity.
- Develop business insights and recommendations.

## Tools and Technologies

- PostgreSQL 16
- pgAdmin 4
- SQL
- GitHub
- CSV datasets

## Dataset Overview

| Dataset | Records |
|---|---:|
| Customers | 300 |
| Deposits | 1,098 |
| Bets | 3,000 |
| Payouts | 2,397 |

All datasets are fictional and were created for educational and portfolio purposes.

## Project Structure

sportsbook-player-transaction-analysis/
│
├── data/
│   ├── README.md
│   ├── customers.csv
│   ├── deposits.csv
│   ├── bets.csv
│   └── payouts.csv
│
├── sql/
│   ├── README.md
│   ├── 01_customer_analysis.sql
│   ├── 02_deposit_analysis.sql
│   ├── 03_betting_analysis.sql
│   ├── 04_payout_analysis.sql
│   ├── 05_customer_value_analysis.sql
│   └── 06_overall_performance.sql
│
├── reports/
│   ├── README.md
│   └── project_report.md
│
├── images/
│   ├── README.md
│   ├── customer_distribution_by_state.png
│   ├── successful_deposits_by_payment_method.png
│   ├── betting_activity_by_sport.png
│   └── monthly_betting_activity.png
│
└── README.md

## Key Findings

- 300 customers were analysed.
- Successful deposits totalled ₦19.26 million.
- Total betting stakes amounted to ₦17.11 million.
- Successful payouts totalled ₦26.15 million.
- Football accounted for 73.5% of recorded bets.
- Bank transfers generated the highest successful deposit value.
- The successful deposit rate was approximately 92.5%.
- The successful payout rate was approximately 92.8%.

## SQL Skills Demonstrated

- SELECT statements
- WHERE filtering
- GROUP BY and ORDER BY
- Aggregate functions
- JOIN operations
- Common Table Expressions (CTEs)
- Subqueries
- CASE statements
- Date functions
- Customer-level calculations
- Business insights and recommendations

## Data Visualisations

### Customer Distribution by State
![Customer Distribution](images/customer_distribution_by_state.png.png)

### Successful Deposits by Payment Method
![Successful Deposits](images/successful_deposits_by_payment_method.png.png)

### Betting Activity by Sport
![Betting Activity by Sport](images/betting_activity_by_sport.png.png)

### Monthly Betting Activity
![Monthly Betting Activity](images/monthly_betting_activity.png.png)


## Project Report

Read the full analysis, findings, limitations and recommendations here:

[View Project Report](reports/project_report.md)

## Data Disclaimer

This project uses synthetic data. It is not based on actual customer records or confidential company information.

## Author

Lisa-Anne Okolie

Aspiring Data Analyst | SQL | PostgreSQL | Data Analysis
