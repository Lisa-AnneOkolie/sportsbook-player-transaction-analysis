# Sportsbook Player & Transaction Analysis

## Project Overview

This project analyses fictional sportsbook customer and transaction data using SQL and PostgreSQL.

The goal is to explore customer demographics, deposit activity, betting behaviour, payout performance and customer transaction patterns to identify useful business insights.

The project demonstrates practical data analysis skills, including data querying, data cleaning considerations, aggregation, joins, subqueries, date functions and business interpretation.

**All datasets used in this project are synthetic and created for educational and portfolio purposes. No real customer or confidential company data is included.**

## Project Objectives

- Analyse customer demographics and distribution.
- Examine deposit transactions and payment methods.
- Understand betting activity across different sports and leagues.
- Analyse payout transactions and payout statuses.
- Explore customer deposit, betting and payout patterns.
- Identify trends and potential areas for business improvement.

## Tools and Technologies

- **PostgreSQL 16:** Database management and SQL analysis.
- **pgAdmin 4:** SQL query execution and database management.
- **Google Sheets:** Data visualisation and charts.
- **GitHub:** Project documentation and version control.

## Dataset Overview

The project uses four fictional datasets:

| Dataset | Number of Records | Description |
|---|---:|---|
| Customers | 300 | Customer demographics and registration details |
| Deposits | 1,098 | Customer deposit transactions |
| Bets | 3,000 | Betting activity and outcomes |
| Payouts | 2,397 | Customer payout transactions |

### Database Tables

- `customers`
- `deposits`
- `bets`
- `payouts`

The tables are connected through customer IDs and bet IDs to support relational analysis.

### Database Setup and Implementation

The database was created and managed using PostgreSQL 16 and pgAdmin 4.

The implementation process involved:

1. Creating the `sportsbook_analysis` database.
2. Creating four relational tables using SQL `CREATE TABLE` statements.
3. Importing the corresponding CSV datasets into each table.
4. Verifying successful imports and record counts.
5. Executing 25 SQL queries to investigate business questions.
6. Using the query results to identify trends, patterns and business insights.

### Database Verification

| Table | Records |
|---|---:|
| Customers | 300 |
| Deposits | 1,098 |
| Bets | 3,000 |
| Payouts | 2,397 |

The database creation script is available in [`sql/00_create_tables.sql`](sql/00_create_tables.sql).

### Database Screenshots

**1. PostgreSQL Database in pgAdmin 4**

![Sportsbook Database](images/pgadmin_database.png)

**2. Database Tables**

![Database Tables](images/pgadmin_tables.png)

**3. Data Import and Record Verification**

![Data Verification](images/pgadmin_data_verification.png)

**4. SQL Query Execution and Results**

![SQL Query Results](images/pgadmin_sql_query.png)

## Project Structure

```text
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
```

## SQL Analysis

The analysis is organised into six SQL files covering 25 business questions.

| SQL File | Analysis Area | Questions |
|---|---|---:|
| 01_customer_analysis.sql | Customer demographics and distribution | 1–5 |
| 02_deposit_analysis.sql | Deposit performance and payment methods | 6–10 |
| 03_betting_analysis.sql | Betting behaviour, sports and markets | 11–17 |
| 04_payout_analysis.sql | Payout performance and trends | 18–21 |
| 05_customer_value_analysis.sql | Customer transaction patterns | 22–24 |
| 06_overall_performance.sql | Overall performance summary | 25 |

### SQL Skills Demonstrated

- SELECT statements
- WHERE and ORDER BY
- GROUP BY and aggregate functions
- JOIN operations
- Common Table Expressions (CTEs)
- CASE statements
- Subqueries
- Date and time functions
- Percentage and ratio calculations
- Business-focused data interpretation

## Key Findings

### 1. Customer Analysis

- The dataset contains **300 customers**.
- Lagos has the highest customer representation, with 86 customers (28.7%).
- Male customers account for 72.7% of the dataset.
- The largest age group is 45–54, representing 29% of customers.
- The average customer age is approximately 39.6 years.

### 2. Deposit Analysis

- A total of 1,098 deposit transactions were recorded.
- Successful deposits totalled **₦19,255,353.32**.
- The deposit success rate was approximately 92.5%.
- Bank Transfer recorded the highest successful deposit value at **₦10,428,438.63**.
- April recorded the highest successful monthly deposit value.

### 3. Betting Analysis

- The dataset contains 3,000 bets.
- Total betting stakes amounted to **₦17,110,920.12**.
- Football accounted for 73.5% of all betting activity.
- Match Winner was the most popular betting market, with 1,132 bets.
- August recorded the highest number of bets.

### 4. Payout Analysis

- The dataset contains 2,397 payout records.
- Successful payouts totalled **₦26,145,702.08**.
- The payout success rate was approximately 92.8%.
- January recorded the highest successful payout value.

### 5. Customer Transaction Patterns

- Customer deposit and payout patterns varied considerably.
- Some customers recorded payout values higher than their successful deposits.
- Some customers also recorded betting stakes significantly higher than their successful deposits.

These ratios are descriptive transaction measures. They do not independently establish customer profitability, customer losses or sportsbook revenue.

## Data Visualisations

The following charts were created using Google Sheets.

### Customer Distribution by State

![Customer Distribution by State](images/customer_distribution_by_state.png.png)

### Successful Deposits by Payment Method

![Successful Deposits by Payment Method](images/successful_deposits_by_payment_method.png.png)

### Betting Activity by Sport

![Betting Activity by Sport](images/betting_activity_by_sport.png.png)

### Monthly Betting Activity

![Monthly Betting Activity](images/monthly_betting_activity.png.png)

## Business Recommendations

Based on the analysis of the synthetic dataset:

1. **Customer segmentation:** Use demographic and transaction patterns to develop more targeted customer engagement strategies.
2. **Payment optimisation:** Investigate failed and pending deposits to identify opportunities to improve payment reliability.
3. **Sports engagement:** Explore the strong concentration of betting activity in football when planning sports-related engagement.
4. **Payout monitoring:** Investigate failed and pending payouts to identify potential operational issues.
5. **Data quality:** Standardise league names and monitor incomplete reporting periods to improve the reliability of future analysis.

These recommendations are exploratory and would require validation against real operational data before implementation.

## Limitations

- The datasets are synthetic and do not represent actual sportsbook operations.
- The analysis is limited to the fields available in the four datasets.
- December activity may represent an incomplete reporting period.
- Betting stakes, deposits and payouts are transaction measures, not direct measures of sportsbook revenue or profit.
- Customer deposit-to-payout and stakes-to-deposit ratios should not be interpreted as customer profitability.

## Project Report

For the detailed methodology, business questions, findings, limitations and recommendations, see:

[View the Full Project Report](reports/project_report.md)

## Conclusion

This project demonstrates how SQL can be used to explore relational transaction data and answer practical business questions.

By analysing customer information, deposits, betting activity and payouts, the project highlights the importance of structured querying, data interpretation and communicating findings through visualisations.

## Author

**Lisa-Anne Okolie**

Aspiring Data Analyst | SQL | PostgreSQL | Data Visualisation

[GitHub Repository](https://github.com/Lisa-AnneOkolie/sportsbook-player-transaction-analysis)
