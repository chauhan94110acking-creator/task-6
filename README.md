# Task 6: Sales Trend Analysis Using Aggregations

## Objective
Analyze monthly revenue and order volume from an `online_sales` table using SQL aggregation functions.

## Tools Used
- MySQL Workbench
- SQL
- CSV dataset

## Files Included
- `dataset/online_sales.csv` - sample online sales dataset with 186 orders
- `sql/online_sales_sample_data.sql` - creates the table and inserts the sample data
- `sql/task6_sales_trend_analysis_mysql.sql` - analysis queries for MySQL
- `sql/task6_sales_trend_analysis_sqlite.sql` - optional SQLite query version
- `results/monthly_sales_summary.csv` - monthly revenue and order volume results
- `results/top_3_months_by_sales.csv` - top 3 months by revenue
- `results/query_output.txt` - easy-to-read SQL output
- `screenshots/monthly_sales_summary.png` - result table screenshot
- `screenshots/top_3_months_by_sales.png` - top 3 result screenshot
- `interview_questions_answers.md` - answers for Task 6 interview questions

## How to Run in MySQL Workbench
1. Create or select a database in MySQL Workbench.
2. Run `sql/online_sales_sample_data.sql`.
3. Run `sql/task6_sales_trend_analysis_mysql.sql`.
4. Compare your output with the CSV files inside the `results` folder.

## SQL Concepts Used
- `SUM()` for monthly revenue
- `COUNT(DISTINCT order_id)` for order volume
- `YEAR()` and `MONTH()` for monthly grouping
- `GROUP BY` for aggregation
- `ORDER BY` for sorting
- `LIMIT` for top 3 months
- `COALESCE()` to handle possible NULL values

## Key Observation
Revenue increases noticeably toward the end of the year. November and December perform strongly, which may indicate higher seasonal demand.

## Submission
Upload all project files to a new GitHub repository and paste the repository link in the internship submission form.
