
-- SQL Fundamentals
-- Practice: Sales Analysis

CREATE TABLE sales (
    sale_id INT,
    region VARCHAR(50),
    product VARCHAR(50),
    sale_amount DECIMAL(10,2)
);

INSERT INTO sales VALUES
(1, 'South', 'Laptop', 1200.00),
(2, 'North', 'Mouse', 150.00),
(3, 'South', 'Keyboard', 250.00),
(4, 'North', 'Laptop', 1100.00),
(5, 'East', 'Mouse', 180.00);

-- 1. Display all sales
SELECT *
FROM sales;

-- 2. Calculate total revenue by region
SELECT
    region,
    SUM(sale_amount) AS total_revenue
FROM sales
GROUP BY region;

-- 3. Find sales above 500
SELECT *
FROM sales
WHERE sale_amount > 500;
