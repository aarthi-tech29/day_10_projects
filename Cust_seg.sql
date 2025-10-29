-- Create database
CREATE DATABASE cust_db;
USE cust_db;
SHOW DATABASES;

-- Create table
CREATE TABLE customers (
    customer_id INT,
    customer_name VARCHAR(50),
    product VARCHAR(50),
    amount DECIMAL(10,2)
);
SELECT * FROM customers;

-- Insert customers
INSERT INTO customers (customer_id, customer_name, product, amount) VALUES 
(1, 'Alice', 'Laptop', 60000),
(1, 'Alice', 'Mouse', 800),
(2, 'Bob', 'Keyboard', 1200),
(3, 'Charlie', 'Monitor', 9000),
(3, 'Charlie', 'Printer', 7000),
(4, 'Diana', 'Laptop', 58000),
(5, 'Eve', 'Mouse', 850),
(5, 'Eve', 'Keyboard', 1150),
(6, 'Frank', 'Monitor', 10000),
(7, 'Grace', 'Printer', 6500);

SELECT * FROM customers;

-- Group by - total spending per customer
SELECT customer_name, SUM(amount) AS total_spent
FROM customers
GROUP BY customer_name;

-- Order by - Rank customers by spending
SELECT customer_name, SUM(amount) AS total_spent
FROM customers
GROUP BY customer_name
ORDER BY total_spent DESC;

-- Limit - Show Only the Top 5 Customers
SELECT customer_name, SUM(amount) AS total_spent
FROM customers
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 5;






