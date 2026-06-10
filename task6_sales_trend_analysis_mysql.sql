-- ============================================================
-- DATA ANALYST INTERNSHIP - TASK 6
-- Sales Trend Analysis Using Aggregations
-- Database: MySQL
-- ============================================================

-- 1. Check the data
SELECT *
FROM online_sales
ORDER BY order_date
LIMIT 10;

-- 2. Monthly revenue and order volume
SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    ROUND(SUM(COALESCE(amount, 0)), 2) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    sales_year,
    sales_month;

-- 3. Filter results for a specific period
SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    ROUND(SUM(COALESCE(amount, 0)), 2) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
WHERE order_date BETWEEN '2024-07-01' AND '2024-12-31'
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    sales_year,
    sales_month;

-- 4. Top 3 months by sales
SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    ROUND(SUM(COALESCE(amount, 0)), 2) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    total_revenue DESC
LIMIT 3;

-- 5. Optional: revenue by product
SELECT
    product_id,
    ROUND(SUM(COALESCE(amount, 0)), 2) AS product_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
GROUP BY product_id
ORDER BY product_revenue DESC;
