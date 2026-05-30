
-- Superstore Sales Analysis - SQL Project

USE superstore_project;

-- SECTION 1: Basic Exploration

-- 1. Total number of orders
SELECT COUNT(DISTINCT order_id) AS total_orders FROM orders;

-- 2. Total number of customers
SELECT COUNT(DISTINCT customer_id) AS total_customers FROM orders;

-- 3. Rows by region
SELECT region, COUNT(*) AS total_rows 
FROM orders 
GROUP BY region;

-- 4. Rows by category
SELECT category, COUNT(*) AS total_rows 
FROM orders 
GROUP BY category;


-- SECTION 2: Sales Analysis

-- 5. Total sales by region
SELECT region, ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;

-- 6. Total sales by category
SELECT category, ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY category
ORDER BY total_sales DESC;

-- 7. Top 10 products by sales
SELECT product_name, ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;


-- SECTION 3: Customer Analysis

-- 8. Top 10 customers by sales
SELECT customer_name, ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- 9. Sales by customer segment
SELECT segment, ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY segment
ORDER BY total_sales DESC;

-- 10. Average order value by segment
SELECT segment, ROUND(AVG(sales), 2) AS avg_order_value
FROM orders
GROUP BY segment
ORDER BY avg_order_value DESC;


-- SECTION 4: Profit Analysis

-- 11. Most profitable category
SELECT category, ROUND(SUM(profit), 2) AS total_profit
FROM orders
GROUP BY category
ORDER BY total_profit DESC;

-- 12. Top 10 states by profit
SELECT state, ROUND(SUM(profit), 2) AS total_profit
FROM orders
GROUP BY state
ORDER BY total_profit DESC
LIMIT 10;

-- 13. Products with negative profit (loss)
SELECT product_name, ROUND(SUM(profit), 2) AS total_profit
FROM orders
GROUP BY product_name
HAVING total_profit < 0
ORDER BY total_profit ASC
LIMIT 10;

-- 14. Profit margin by category
SELECT category, 
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_pct
FROM orders
GROUP BY category
ORDER BY profit_margin_pct DESC;



-- SECTION 5: Time Analysis

-- 15. Total sales by year
SELECT YEAR(order_date) AS year, ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY year
ORDER BY year ASC;

-- 16. Total sales by month
SELECT MONTH(order_date) AS month, ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY month
ORDER BY month ASC;

-- 17. Best performing month each year
SELECT YEAR(order_date) AS year, MONTH(order_date) AS month, 
       ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY year, month
ORDER BY year ASC, total_sales DESC;

-- 18. Sales growth year over year
SELECT YEAR(order_date) AS year,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(sales) - LAG(SUM(sales)) OVER (ORDER BY YEAR(order_date)), 2) AS yoy_growth
FROM orders
GROUP BY year
ORDER BY year ASC;