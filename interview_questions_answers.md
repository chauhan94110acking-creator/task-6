# Task 6 Interview Questions and Answers

## 1. How do you group data by month and year?
Use `YEAR(order_date)` and `MONTH(order_date)` in the `SELECT` clause and repeat them in the `GROUP BY` clause.

## 2. What is the difference between COUNT(*) and COUNT(DISTINCT col)?
`COUNT(*)` counts all rows. `COUNT(DISTINCT col)` counts only unique non-NULL values in the selected column.

## 3. How do you calculate monthly revenue?
Use `SUM(amount)` after grouping rows by year and month. `COALESCE(amount, 0)` can be used if NULL values are possible.

## 4. What are aggregate functions in SQL?
Aggregate functions perform calculations on multiple rows and return a summarized value. Common examples are `SUM()`, `COUNT()`, `AVG()`, `MIN()`, and `MAX()`.

## 5. How do you handle NULLs in aggregates?
`SUM()` and `AVG()` ignore NULL values. To treat NULL as zero, use `COALESCE(column_name, 0)`.

## 6. What is the role of ORDER BY and GROUP BY?
`GROUP BY` combines rows into summary groups. `ORDER BY` sorts the final output.

## 7. How do you get the top 3 months by sales?
Group the data by year and month, calculate `SUM(amount)`, sort revenue in descending order, and use `LIMIT 3`.
