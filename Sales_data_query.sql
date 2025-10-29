-- Create database
CREATE DATABASE sales_db;
USE sales_db;
SHOW DATABASES;

-- Create table
CREATE TABLE sales (
    order_id INT PRIMARY KEY,
    product VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2),
    region VARCHAR(50)
);

SELECT * FROM sales;

-- Insert records
INSERT INTO sales (order_id, product, quantity, price, region) VALUES 
(1, 'Laptop', 3, 60000, 'East'),
(2, 'Mouse', 10, 800, 'West'),
(3, 'Keyboard', 6, 1200, 'East'),
(4, 'Monitor', 2, 9000, 'South'),
(5, 'Mouse', 8, 850, 'East'),
(6, 'Printer', 4, 7000, 'North'),
(7, 'Laptop', 5, 58000, 'West'),
(8, 'Keyboard', 3, 1150, 'South');

SELECT * FROM sales;

-- Query 1 (Aggregation): Find the total revenue from all sales.
SELECT SUM(quantity * price) AS total_revenue
FROM sales;

-- Query 2 (Filtering and Ordering): 
-- Find all sales in the 'East' region that had a quantity greater than 5, and order them by price in descending order

SELECT *
FROM sales
WHERE region = 'East' AND quantity > 5
ORDER BY price DESC;

SELECT * FROM sales;


--  Query 3 (Grouping): Find the average price of sales for each product. 
SELECT product, ROUND(AVG(price),2) AS avg_price
FROM sales
GROUP BY product;






