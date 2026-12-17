DROP TABLE IF EXISTS sales;
CREATE TABLE sales (
	order_id INT PRIMARY KEY,
	order_date DATE,
	region VARCHAR(50),
	category VARCHAR(50),
	product_name VARCHAR(100),
	quantity INT,
	unit_price DECIMAL (10, 2),
	total_amount DECIMAL(10, 2)
);

INSERT INTO sales VALUES
(101, '2026-01-12', 'North', 'Electronics', 'Wireless Mouse', 5, 800.00, 4000.00),
(102, '2026-01-18', 'West', 'Apparel', 'Cotton Kurta', 10, 1200.00, 12000.00),
(103, '2026-01-25', 'South', 'Electronics', 'Bluetooth Speaker', 4, 2500.00, 10000.00),
(104, '2026-02-04', 'North', 'Furniture', 'Office Chair', 2, 7500.00, 15000.00),
(105, '2026-02-14', 'West', 'Electronics', 'USB-C Hub', 8, 1500.00, 12000.00),
(106, '2026-02-20', 'South', 'Apparel', 'Denim Jacket', 6, 2200.00, 13200.00),
(107, '2026-03-05', 'East', 'Furniture', 'Study Desk', 3, 6000.00, 18000.00),
(108, '2026-03-11', 'North', 'Electronics', 'Mechanical Keyboard', 4, 3500.00, 14000.00),
(109, '2026-03-19', 'West', 'Furniture', 'Bookshelf', 2, 4500.00, 9000.00),
(110, '2026-03-27', 'South', 'Electronics', 'Webcam HD', 7, 2000.00, 14000.00);


-- SQL Aggregations (GROUP BY, HAVING, & Window Functions)

-- 1. Overall KPI summary using COUNT, SUM, AVG, MAX, and MIN
SELECT
	COUNT(order_id) AS total_orders,
	SUM(total_amount)AS total_revenue,
	ROUND(AVG(total_amount), 2) AS avg_order_value,
	MAX(total_amount) AS highest_order_value,
	MIN(total_amount) AS lowest_order_value
FROM sales;

-- 2. Total revenue and order count by Region (Group By region)
SELECT 
    region,
    COUNT(order_id) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(total_amount) AS region_revenue
FROM sales
GROUP BY region
ORDER BY region_revenue DESC;

-- 3. Category performance analysis using AVG, MIN, and MAX (Group By category)
SELECT 
    category,
    COUNT(order_id) AS order_count,
    ROUND(AVG(unit_price), 2) AS avg_unit_price,
    MIN(total_amount) AS min_sale,
    MAX(total_amount) AS max_sale
FROM sales
GROUP BY category;

-- 4. Monthly sales trend (Group By month)
SELECT 
    strftime('%Y-%m', order_date) AS sales_month,
    COUNT(order_id) AS monthly_orders,
    SUM(total_amount) AS monthly_revenue
FROM sales 
GROUP BY strftime('%Y-%m', order_date)
ORDER BY sales_month ASC;  

-- 5. Multi dimensional Grouping by Region, Category, and Month
SELECT 
    region,
    category,
    strftime('%Y-%m', order_date) AS sales_month,
    SUM(quantity) AS units_sold,
    SUM(total_amount) AS total_revenue
FROM sales 
GROUP BY region, category, strftime('%Y-%m', order_date)
ORDER BY sales_month, region;

-- 6. High performing Regions filter using HAVING (Revenue > 25000)
 SELECT 
    region,
    COUNT(order_id) AS total_orders,
    SUM(total_amount) AS total_revenue
FROM sales
GROUP BY region
HAVING SUM(total_amount) > 25000
ORDER BY total_revenue DESC;

-- 7. Categories with Strong Average order value using HAVING (AVG > 10,000)
SELECT 
    category,
    COUNT(order_id) AS total_orders,
    ROUND(AVG(total_amount), 2) AS avg_order_revenue
FROM sales
GROUP BY category
HAVING AVG(total_amount) > 10000;

-- 8. Combining WHERE (row filter) and HAVING (Group filter)
SELECT 
    region,
    category,
    COUNT(order_id) AS order_count,
    SUM(total_amount) AS filtered_revenue
FROM sales
WHERE order_date >= '2026-01-01'
GROUP BY region, category
HAVING COUNT(order_id) >= 2;

-- 9. Running Total of sales over Time & Regional share using SUM, OVER 
SELECT 
    order_id,
    order_date,
    region,
    category,
    total_amount,
    SUM(total_amount) OVER (ORDER BY order_date, order_id) AS running_total_revenue,
    SUM(total_amount) OVER (PARTITION BY region) AS total_region_revenue
FROM sales
ORDER BY order_date, order_id;