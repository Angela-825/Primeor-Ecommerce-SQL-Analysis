CREATE DATABASE [Primeor Project]
-- 1. Top 10 profitable products
SELECT TOP 10 
	product_name,
	SUM(profit) AS total_profit
FROM orders_clean
GROUP BY product_name
ORDER BY total_profit DESC;

-- 2. Top 10 Customers by Sales
SELECT TOP 10
	customer_name,
	SUM(sales) AS total_sales
FROM orders_clean
GROUP BY customer_name
ORDER BY total_sales DESC;

-- 3. Region-wise total sales
SELECT
	region,
	SUM(sales) AS total_sales
FROM orders_clean
GROUP BY region
ORDER BY total_sales DESC;

-- 4. Category-wise average profit
SELECT 
	category,
	AVG(profit) AS avg_profit
FROM orders_clean
GROUP BY category
ORDER BY avg_profit DESC;

-- 5. Highest discount category
SELECT TOP 1
	category,
	AVG(discount) AS avg_discount
FROM orders_clean
GROUP BY category
ORDER BY avg_discount DESC;

-- 6. Orders with negative profit
SELECT 
	order_id,
	order_date,
	product_name,
	sales,
	profit
FROM orders_clean
WHERE profit < 0
ORDER BY profit ASC;

-- 7. Monthly sales trend
SELECT
	YEAR(order_date) AS order_year,
	MONTH(order_date) AS order_month,
	SUM(sales) AS total_sales
FROM orders_clean
GROUP BY YEAR(order_date),MONTH(order_date)
ORDER BY order_year, order_month;

-- 8. Market-wise revenue analysis
SELECT 
	market,
	SUM(sales) AS total_sales
FROM orders_clean
GROUP BY market
ORDER BY total_sales DESC;

-- 9. a. Top performing sub-categories (ranked by total sales)
SELECT
	sub_category,
	SUM(sales) AS total_sales
FROM orders_clean
GROUP BY sub_category
ORDER BY total_sales DESC;

	-- b. Top performing sub-categories (ranked by total profit)
SELECT
	sub_category,
	SUM(profit) AS total_profit
FROM orders_clean
GROUP BY sub_category
ORDER BY total_profit DESC;

-- 10. Ship mode usage
SELECT 
	ship_mode,
	COUNT(*) AS count_ship_mode
FROM orders_clean
GROUP BY ship_mode
ORDER BY count_ship_mode DESC;

/* 
SQL INSIGHTS
1. Highest-revenue market:
APAC generates the most revenue at 3,581,785, about 28% of total sales.
EU is second at 2,937,166 (about 23%). Together, those two markets account for over half of all revenue.

2. Least profitable categories:
Office supplies has the lowest average profit per order line (about 16.58), followed by furniture (about 29.00); Technology is the highest (about 65.46).
Furniture also has the lowest total profit (about 286,125), and the highest average discount (about 16.8%).

3. Most commonly used shipping mode:
Standard class is used most, with 30,764 of 51,271 orderlines (about 60%). Second class follows with about 20%, First class about 15%, and Same day about 5%.
*/
