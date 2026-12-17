-- Week 1 - Day 2: SQL Joins - Combining Tables
-- Setup: Create two related tables (customers and orders)

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
	customer_id INT PRIMARY KEY,
	customer_name VARCHAR(50),
	city VARCHAR(30),
	referrer_id INT
);

CREATE TABLE orders (
	order_id INT PRIMARY KEY,
	customer_id INT,
	product VARCHAR(40),
	amount DECIMAL(10, 2)
);

INSERT INTO customers VALUES
	(1, 'Aarav Sharma', 'Mumbai', NULL),
	(2, 'Priya Verma', 'Bengaluru', 1),
	(3, 'Rohan Gupta', 'Delhi', 1),
	(4, 'Meera Iyer', 'Pune', 2);

INSERT INTO orders VALUES
	(501, 1, 'Laptop', 55000.00),
	(502, 1, 'Wireless Mouse', 1200.00),
	(503, 2, 'Office Chair', 14500.00),
	(504, 3, 'Monitor', 18000.00),
	(505, 99, 'Keyboard', 2500.00);


-- 1. INNER JOIN: Only customers who have placed at least one order
SELECT c.customer_id, c.customer_name, c.city, o.order_id, o.product, 
o.amount FROM customers AS c INNER JOIN orders AS o ON c.customer_id = 
o.customer_id;

-- 2. LEFT JOIN: All customers, including those with no orders (Meers Iyer shows NULL)
SELECT c.customer_id, c.customer_name, c.city, o.order_id, o.product, o.amount 
FROM customers AS c LEFT JOIN orders AS o ON c.customer_id = o.customer_id;

-- 3. RIGHT JOIN: All orders, including orders without a matching customer (order 505 shows NULL customer)
SELECT c.customer_id, c.customer_name, o.order_id, o.product, o.amount 
FROM customers AS c RIGHT JOIN orders AS o ON 
c.customer_id = o.customer_id;

-- 4. FULL OUTER JOIN: Every customer and every order, matched where possible
SELECT c.customer_id, c.customer_name, o.order_id, o.product, o.amount 
FROM customers AS c FULL OUTER JOIN orders AS o ON c.customer_id = 
o.customer_id;

-- 5. DUPLICATE ROWS IN JOINS: Problem vs. Fix
-- Problem: Joining customers to orders repeats Aarav Sharma twice because he placed 2 orders
SELECT c.customer_id, c.customer_name, c.city FROM customers AS c 
INNER JOIN orders AS o ON c.customer_id = o.customer_id;

-- Fix A (Using DISTINCT): Get a clean list of unique customers who placed orders
SELECT DISTINCT c.customer_id, c.customer_name, c.city FROM customers 
AS c INNER JOIN orders AS o ON c.customer_id = o.customer_id; 

-- Fix B (Using Group By): Aggregate multiple orders into one summary row per customer
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS 
total_orders, SUM(o.amount) AS total_spent FROM customers AS c 
INNER JOIN orders AS o ON c.customer_id = o.customer_id GROUP BY 
c.customer_id, c.customer_name;

-- 6. SELF JOIN: Match customers with the existing customer who referred them
SELECT c1.customer_name AS customer, c2.customer_name AS referred_by 
FROM customers AS c1 LEFT JOIN customers AS c2 ON c1.referrer_id = 
c2.customer_id;