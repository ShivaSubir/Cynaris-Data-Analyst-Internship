DROP TABLE IF EXISTS sales_day4;

CREATE TABLE sales_day4 
(sale_id INTEGER PRIMARY KEY,
rep_name TEXT NOT NULL,
region TEXT NOT NULL,
category TEXT NOT NULL,
sale_amount INTEGER NOT NULL,
sale_date TEXT NOT NULL);

-- Insert sample data (12 rows)

INSERT INTO sales_day4 (sale_id, rep_name, region, category, sale_amount, sale_date) VALUES (101, 'Aarav Sharma', 'North', 'Electronics', 45000, '2026-11-01'),
(102, 'Priya Verma', 'North', 'Furniture', 28000, '2026-11-03'),
(103, 'Rohan Gupta', 'North', 'Electronics', 62000, '2026-11-05'),
(104, 'Sneha Patel', 'West', 'Electronics', 55000, '2026-11-02'),
(105, 'Vikram Rao', 'West', 'Furniture', 71000, '2026-11-04'),
(106, 'Ananya Nair', 'West', 'Clothing', 19000, '2026-11-06'),
(107, 'Karthik Reddy', 'South', 'Electronics', 80000, '2026-11-01'),
(108, 'Meera Iyer', 'South', 'Clothing', 34000, '2026-11-03'),
(109, 'Siddharth Joshi', 'South', 'Furniture', 49000, '2026-11-05'),
(110, 'Neha Kapoor', 'East', 'Electronics', 38000, '2026-11-02'),
(111, 'Arjun Das', 'East', 'Furniture', 52000, '2026-11-04'),
(112, 'Divya Menon', 'East', 'Clothing', 25000, '2026-11-06');


-- 1. Non correlated subquery to find above average sales
SELECT sale_id, rep_name, region, sale_amount
FROM sales_day4 WHERE sale_amount > (SELECT AVG(sale_amount)
FROM sales_day4) ORDER BY sale_amount DESC;


-- 2. Correlated subquery to find the top performer per region
SELECT s1.region, s1.rep_name, s1.category, s1.sale_amount AS top_sale
FROM sales_day4 s1 WHERE s1.sale_amount = 
(SELECT MAX(s2.sale_amount) FROM sales_day4 s2 WHERE 
s2.region = s1.region) ORDER BY s1.region;


-- 3. Rewrite a nested subquery as a CTE using the WITH clause
WITH ElectronicsAvg AS (SELECT AVG(sale_amount) AS 
avg_elec_sale FROM sales_day4 WHERE category = 'Electronics')
SELECT s.sale_id, s.rep_name, s.category, 
s.sale_amount, ROUND(e.avg_elec_sale, 2) AS electronics_avg_benchmark 
FROM sales_day4 s CROSS JOIN ElectronicsAvg e 
WHERE s.sale_amount > e.avg_elec_sale;


-- 4. Chain 2 CTEs in a single query 
WITH RegionalTotals AS (
SELECT region, COUNT(sale_id) AS total_orders, 
SUM(sale_amount) AS total_revenue FROM sales_day4 
GROUP BY region), 
HighPerformingRegions AS(SELECT region, total_orders, 
total_revenue FROM RegionalTotals WHERE total_revenue 
> 130000) 
SELECT region, total_orders, total_revenue, ROUND(
total_revenue * 1.0 / total_orders, 2) AS 
avg_order_value FROM HighPerformingRegions ORDER BY 
total_revenue DESC;  