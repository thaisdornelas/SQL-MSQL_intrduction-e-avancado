
-- SQL JOINs
-- Practice: Combining customer and sales data

CREATE TABLE customers (
    customer_id INT,
    customer_name VARCHAR(100),
    region VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT,
    customer_id INT,
    order_amount DECIMAL(10,2)
);

INSERT INTO customers VALUES
(1, 'Ana', 'South'),
(2, 'John', 'North'),
(3, 'Maria', 'East');

INSERT INTO orders VALUES
(101, 1, 500.00),
(102, 2, 300.00),
(103, 1, 700.00),
(104, 3, 250.00);

-- 1. INNER JOIN: customers with orders
SELECT
    c.customer_name,
    o.order_id,
    o.order_amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id;

-- 2. LEFT JOIN: all customers, including those without orders
SELECT
    c.customer_name,
    o.order_id,
    o.order_amount
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id;

-- 3. Total revenue by customer
SELECT
    c.customer_name,
    SUM(o.order_amount) AS total_revenue
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_name;
