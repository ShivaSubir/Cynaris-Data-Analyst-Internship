-- Week 1 Day 1 SQL Fundamentals
CREATE TABLE sales (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(30),
    category VARCHAR(30),
    amount DECIMAL(10, 2),
    order_date DATE,
    discount DECIMAL(5, 2)
);

INSERT INTO sales VALUES
(101, 'Aarav Sharma', 'Mumbai', 'Electronics', 45000.00, '2026-12-01', 1500.00),
(102, 'Priya Verma', 'Bengaluru', 'Furniture', 18500.00, '2026-12-02', NULL),
(103, 'Rohan Gupta', 'Delhi', 'Electronics', 62000.00, '2026-12-03', 3000.00),
(104, 'Ananya Singh', 'Patna', 'Clothing', 3200.00, '2026-12-04', 200.00),
(105, 'Vikram Patel', 'Ahmedabad', 'Groceries', 1450.00, '2026-12-05', NULL),
(106, 'Sneha Nair', 'Bengaluru', 'Electronics', 29000.00, '2026-12-06', 1000.00),
(107, 'Arjun Reddy', 'Hyderabad', 'Furniture', 22000.00, '2026-12-07', 1200.00),
(108, 'Kavita Joshi', 'Pune', 'Clothing', 4800.00, '2026-12-08', NULL),
(109, 'Siddharth Roy', 'Kolkata', 'Electronics', 51000.00, '2026-12-09', 2500.00),
(110, 'Meera Iyer', 'Mumbai', 'Groceries', 2100.00, '2026-12-10', 100.00);


-- 1. Basic SELECT: Retrieve all records from the sales tabledemo
SELECT * FROM sales;

-- 2. SELECT specific columns with comparison operator (>)
SELECT order_id, customer_name, amount FROM sales WHERE amount > 20000;

-- 3. WHERE with AND operator: High value Electronics orders
SELECT order_id, customer_name, city, amount FROM sales WHERE category = 'Electronics' 
AND amount >= 30000;

-- 4. WHERE with OR operator: Orders from Mumbai or Bengaluru
SELECT order_id, customer_name, city, amount FROM sales WHERE city = 'Mumbai' OR 
city = 'Bengaluru';

-- 5. WHERE with NOT operator: Exclude Groceries category
SELECT order_id, customer_name, category, amount FROM sales WHERE NOT category = 'Groceries';

--6. LIKE operator (starts with): Customers whose names start with 'A' 
SELECT order_id, customer_name, city FROM sales WHERE customer_name LIKE 'A%';

-- 7. LIKE operator (pattern match): Cities ending with 'i' 
SELECT order_id, customer_name, city FROM sales WHERE city LIKE '%i';

--8. IN operator: Orders from specific metro cities 
SELECT order_id, customer_name, city, amount FROM sales WHERE city IN ('Mumbai', 'Delhi', 'Pune');

-- 9. BETWEEN operator: Mid range orders between 5000 and 30000
SELECT order_id, customer_name, category, amount FROM sales WHERE amount BETWEEN 
5000 AND 30000;

-- 10. IS NULL operator: Orders where no discount was applied 
SELECT order_id, customer_name, category, amount, discount FROM sales WHERE discount IS NULL;
