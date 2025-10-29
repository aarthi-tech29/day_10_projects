-- Create database
CREATE DATABASE stock_db;
USE stock_db;
SHOW DATABASES;

-- Create table
CREATE TABLE inventory (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    quantity INT,
    price DECIMAL(10, 2)
);

SELECT * FROM inventory;

-- Insert - add products to the inventory
INSERT INTO inventory (product_id, product_name, quantity, price) VALUES 
(1, 'Laptop', 20, 60000),
(2, 'Mouse', 50, 800),
(3, 'Keyboard', 30, 1200),
(4, 'Monitor', 15, 9000);

SELECT * FROM inventory;

-- To check stock of a specific product
SELECT quantity FROM inventory WHERE product_name = 'Laptop';

-- Update - reduce stock after a sale
SET SQL_SAFE_UPDATES = 0;
UPDATE inventory
SET quantity = quantity - 5
WHERE product_name = 'Laptop';

SELECT * FROM inventory;

-- Insert – Add the new product

INSERT INTO inventory (product_id, product_name, quantity, price)
VALUES (5, 'Printer', 10, 7000);

SELECT * FROM inventory;





