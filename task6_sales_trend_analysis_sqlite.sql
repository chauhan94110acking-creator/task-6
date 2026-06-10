-- Optional SQLite version of the monthly trend query
SELECT
    CAST(strftime('%Y', order_date) AS INTEGER) AS sales_year,
    CAST(strftime('%m', order_date) AS INTEGER) AS sales_month,
    ROUND(SUM(COALESCE(amount, 0)), 2) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
GROUP BY
    CAST(strftime('%Y', order_date) AS INTEGER),
    CAST(strftime('%m', order_date) AS INTEGER)
ORDER BY sales_year, sales_month;
