
# Sportsbook Player & Transaction Analysis

## 1. Project Overview

This project analyses fictional sportsbook customer and transaction data using PostgreSQL.

The objective was to explore customer demographics, deposit behaviour, betting activity, payout patterns and customer-level transaction metrics.

The analysis was completed using SQL queries involving filtering, aggregation, joins, subqueries, Common Table Expressions (CTEs) and date functions.

## 2. Business Objectives

The project aimed to answer the following questions:

- Who are the sportsbook customers?
- How do customers deposit money?
- Which sports, leagues and betting markets attract the most activity?
- What are the trends in betting activity?
- How do payouts vary by status and over time?
- Which customers have the highest deposit, betting and payout activity?
- What does the overall transaction activity look like?

## 3. Tools Used

- PostgreSQL 16
- pgAdmin 4
- SQL
- GitHub
- CSV datasets

## 4. Dataset Overview

The project uses four fictional datasets:

| Dataset | Number of Records |
|---|---:|
| Customers | 300 |
| Deposits | 1,098 |
| Bets | 3,000 |
| Payouts | 2,397 |

All data is synthetic and was created for educational and portfolio purposes.

## 5. Key Findings

### Customer Analysis

- The dataset contains 300 customers.
- Lagos has the highest number of registered customers, with 86 customers.
- Male customers account for 72.7% of the dataset, while female customers account for 27.3%.
- The largest age group is 45–54, representing 29% of customers.
- The average customer age is 39.6 years.

### Deposit Analysis

- There were 1,098 deposit transactions.
- Total deposit value across all statuses was ₦20,860,524.28.
- Successful deposits accounted for 1,016 transactions.
- The successful deposit rate was approximately 92.5%.
- Successful deposits were worth ₦19,255,353.32.
- Bank transfers generated the highest successful deposit value, at ₦10,428,438.63.
- April recorded the highest successful monthly deposit value among the months analysed.

### Betting Analysis

- The dataset contains 3,000 bets.
- Total betting stakes amounted to ₦17,110,920.12.
- Average stake per bet was ₦5,703.64.
- Football accounted for 73.5% of all bets, making it the most popular sport.
- Match Winner was the most popular betting market, with 1,132 bets.
- August recorded the highest monthly betting activity by number of bets.
- Lost bets accounted for 56.4% of all recorded bets.

### Payout Analysis

- There were 2,397 payout records.
- Total payout value across all statuses was ₦27,869,104.37.
- Successful payouts accounted for 2,225 transactions.
- The successful payout rate was approximately 92.8%.
- Successful payouts amounted to ₦26,145,702.08.
- January recorded the highest successful monthly payout value.

### Customer Value Analysis

- Customer 118 had the highest difference between successful deposits and successful payouts among the customers ranked.
- Some customers had payout-to-deposit ratios significantly above 100%.
- Some customers also recorded betting stakes several times higher than their successful deposits.

These ratios may reflect the reuse of winnings, opening balances, bonuses or other funding sources. They should not be interpreted as direct measures of customer profitability or operator profit.

## 6. Business Insights and Recommendations

### 1. Review Deposit Failures

Approximately 7.5% of deposit transactions were unsuccessful or pending.

The business could investigate payment failures and review payment processing to improve the deposit experience.

### 2. Prioritise Popular Sports

Football represents the largest share of betting activity.

The business could use this information when planning sports content, promotions and market availability.

### 3. Monitor Payout Processing

Approximately 7.2% of payout records were failed or pending.

The business should investigate unsuccessful payouts and monitor processing times to improve customer trust.

### 4. Monitor Customer Activity

Customer-level deposit, betting and payout patterns can help identify different customer behaviour segments.

These insights could support more relevant customer engagement and responsible gambling monitoring.

### 5. Improve Data Quality

Similar league names appeared in the dataset, including NPFL and Nigerian Premier League.

Standardising category names would improve reporting accuracy and reduce duplicate classifications.

## 7. Limitations

- The datasets are fictional and do not represent actual sportsbook operations.
- Betting stakes are not equivalent to sportsbook revenue.
- Deposits minus payouts do not represent sportsbook profit.
- Customer-level ratios do not account for every possible funding source or account balance.
- December contains fewer records than several other months and may represent a partial reporting period.
- The analysis is descriptive and does not establish the causes of observed patterns.

## 8. Conclusion

This project demonstrates how SQL can be used to analyse customer information and transaction activity in a sportsbook environment.

By analysing 300 customers, 1,098 deposits, 3,000 bets and 2,397 payouts, the project identified patterns in customer demographics, payment methods, betting preferences and payout activity.

The project strengthened practical skills in SQL querying, data aggregation, joins, CTEs, subqueries and business-focused data interpretation.

## 9. Project Deliverables

- Four synthetic CSV datasets.
- Six SQL analysis files.
- Twenty-five business questions answered using SQL.
- Written analysis and business recommendations.

