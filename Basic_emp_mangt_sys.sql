-- Project 1: Basic Employee Management System 
-- Objective: Simulate a simple employee database and perform basic CRUD operations. 

-- Create database
CREATE DATABASE emp_db;

USE emp_db;

SHOW DATABASES;
-- Create a table 
CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2)
);

SELECT * FROM employees;

-- Insert records
INSERT INTO employees (id, name, department, salary) 
VALUES (1, 'Alice', 'Engineering', 70000);

INSERT INTO employees (id, name, department, salary) 
VALUES (2, 'Bob', 'Marketing', 60000);

SELECT * FROM employees;

-- Update records
-- go to Edit > Preferences.Select the SQL Editor tab.Uncheck the "Safe Updates" box.Click OK.

SET SQL_SAFE_UPDATES = 0;
UPDATE employees
SET salary = 75000
WHERE name = 'Alice';

SELECT * FROM employees;

-- Delete records
DELETE FROM employees
WHERE name = 'Bob';

SELECT * FROM employees;





