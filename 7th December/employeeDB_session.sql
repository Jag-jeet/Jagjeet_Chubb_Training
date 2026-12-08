-- ============================================================================
-- SQL Server (T-SQL) Session Script: Employee Management Database
-- ============================================================================

-- 1. Create and switch to the database
CREATE DATABASE employeeDB;
GO

USE employeeDB;
GO

-- 2. Create the employees table
CREATE TABLE employees (
    employeeID INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10,2),
    city VARCHAR(50),
    joiningDate DATE
);
GO

-- 3. Insert sample employee records
INSERT INTO employees (name, department, salary, city, joiningDate)
VALUES
    ('Aarav Sharma', 'IT', 65000.00, 'Bangalore', '2023-04-15'),
    ('Priya Nair', 'Finance', 58000.00, 'Mumbai', '2022-08-10'),
    ('Rohan Verma', 'IT', 48000.00, 'Bangalore', '2024-01-20'),
    ('Ananya Iyer', 'Finance', 72000.00, 'Chennai', '2021-11-05'),
    ('Vikram Singh', 'HR', 45000.00, 'Delhi', '2023-07-12'),
    ('Sneha Reddy', 'IT', 82000.00, 'Hyderabad', '2020-09-01'),
    ('Karthik Menon', 'Marketing', 52000.00, 'Pune', '2023-02-18');
GO

-- View all records after initial insert
SELECT * FROM employees;
GO

-- 4. Practice DML commands (Update / Delete)
-- Update salary for employeeID = 1
UPDATE employees
SET salary = 70000.00
WHERE employeeID = 1;
GO

-- Update city for an employee
UPDATE employees
SET city = 'Bangalore'
WHERE employeeID = 6;
GO

-- Delete a record (e.g., employeeID = 5)
DELETE FROM employees
WHERE employeeID = 5;
GO

-- View all records after DML operations
SELECT * FROM employees;
GO

-- 5. Final required queries
-- Retrieve all employees from the Finance department
SELECT * FROM employees
WHERE department = 'Finance';
GO

-- Retrieve employees earning more than 50K
SELECT * FROM employees
WHERE salary > 50000;
GO

-- Retrieve IT employees from Bangalore
SELECT * FROM employees
WHERE department = 'IT' AND city = 'Bangalore';
GO
