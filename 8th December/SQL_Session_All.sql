CREATE DATABASE ShoppingDB;
GO

USE ShoppingDB;
GO

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(50)
);
GO

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
GO

INSERT INTO Customers (CustomerID, CustomerName, Email, City) VALUES
(1, 'Kiran', 'kiran@example.com', 'Hyderabad'),
(2, 'Meera', 'meera@example.com', 'Mumbai'),
(3, 'David', 'david@example.com', 'Bangalore'),
(4, 'Farhan', 'farhan@example.com', 'Delhi'),
(5, 'Kavya', 'kavya@example.com', 'Chennai');
GO

INSERT INTO Orders (OrderID, CustomerID, OrderDate, Amount) VALUES
(101, 1, '2026-12-01', 15000),
(102, 2, '2026-12-02', 8500),
(103, 1, '2026-12-03', 22000),
(104, 3, '2026-12-04', 4500),
(105, 4, '2026-12-05', 12000),
(106, 2, '2026-12-06', 7500);
GO

SELECT * FROM Customers;
SELECT * FROM Orders;
GO

UPDATE Customers
SET City = 'Hyderabad'
WHERE CustomerID = 2;
GO

SELECT * FROM Customers;
GO


-- Normalization & Company DB
CREATE DATABASE company;
GO

USE company;
GO

CREATE TABLE departments (
    departmentID INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    manager VARCHAR(100)
);
GO

CREATE TABLE employees (
    employeeID INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100),
    salary DECIMAL(10, 2),
    departmentID INT,
    FOREIGN KEY (departmentID) REFERENCES departments(departmentID)
);
GO

CREATE TABLE skills (
    skillID INT IDENTITY(1,1) PRIMARY KEY,
    skillName VARCHAR(50)
);
GO

CREATE TABLE employeeSkills (
    employeeID INT,
    skillID INT,
    PRIMARY KEY (employeeID, skillID),
    FOREIGN KEY (employeeID) REFERENCES employees(employeeID),
    FOREIGN KEY (skillID) REFERENCES skills(skillID)
);
GO

INSERT INTO departments (name, manager) VALUES
('IT', 'Suresh'),
('HR', 'Anita'),
('Finance', 'Rajesh');
GO

INSERT INTO employees (name, salary, departmentID) VALUES
('Rahul', 50000, 1),
('Sneha', 65000, 1),
('Amit', 48000, 2),
('Neha', 72000, 3);
GO

INSERT INTO skills (skillName) VALUES
('C#'),
('SQL'),
('Java');
GO

INSERT INTO employeeSkills (employeeID, skillID) VALUES
(1, 1),
(1, 2),
(2, 2),
(2, 3);
GO

SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM skills;
SELECT * FROM employeeSkills;
GO


-- Joins DB
CREATE DATABASE joinsDB;
GO

USE joinsDB;
GO

CREATE TABLE departments (
    departmentID INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    manager VARCHAR(100)
);
GO

CREATE TABLE employees (
    employeeID INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100),
    salary DECIMAL(10, 2),
    departmentID INT,
    FOREIGN KEY (departmentID) REFERENCES departments(departmentID)
);
GO

INSERT INTO departments (name, manager) VALUES
('IT', 'Suresh'),
('HR', 'Anita'),
('Marketing', 'Vikram');
GO

INSERT INTO employees (name, salary, departmentID) VALUES
('Rahul', 50000, 1),
('Sneha', 65000, 1),
('Amit', 48000, 2),
('Karan', 55000, NULL);
GO

SELECT E.name AS EmployeeName, D.name AS DepartmentName
FROM employees AS E
INNER JOIN departments AS D ON E.departmentID = D.departmentID;
GO

SELECT E.name AS EmployeeName, D.name AS DepartmentName
FROM employees AS E
LEFT JOIN departments AS D ON E.departmentID = D.departmentID;
GO

SELECT E.name AS EmployeeName, D.name AS DepartmentName
FROM employees AS E
RIGHT JOIN departments AS D ON E.departmentID = D.departmentID;
GO

SELECT E.name AS EmployeeName, D.name AS DepartmentName
FROM employees AS E
FULL OUTER JOIN departments AS D ON E.departmentID = D.departmentID;
GO


-- Common Table Expressions (CTEs)
USE company;
GO

WITH HighSalaryEmployees AS (
    SELECT employeeID, name, salary
    FROM employees
    WHERE salary >= 60000
)
SELECT * FROM HighSalaryEmployees;
GO

WITH DeptEmployees AS (
    SELECT e.name AS empName, d.name AS deptName
    FROM employees AS e
    JOIN departments AS d ON e.departmentID = d.departmentID
)
SELECT * FROM DeptEmployees
WHERE deptName = 'IT';
GO


-- Stored Procedures
USE company;
GO

CREATE PROCEDURE getAllEmployees AS
BEGIN
    SELECT * FROM employees;
END;
GO

EXEC getAllEmployees;
GO

CREATE PROCEDURE getEmployeesByDept (@deptID INT) AS
BEGIN
    SELECT * FROM employees WHERE departmentID = @deptID;
END;
GO

EXEC getEmployeesByDept 1;
GO

CREATE PROCEDURE getEmployeesBySalaryRange (@minSalary DECIMAL(10, 2), @maxSalary DECIMAL(10, 2)) AS
BEGIN
    SELECT * FROM employees WHERE salary BETWEEN @minSalary AND @maxSalary;
END;
GO

EXEC getEmployeesBySalaryRange 45000, 75000;
GO

CREATE PROCEDURE findEmployee (@empID INT) AS
BEGIN
    IF EXISTS (SELECT 1 FROM employees WHERE employeeID = @empID)
    BEGIN
        SELECT * FROM employees WHERE employeeID = @empID;
    END
    ELSE
    BEGIN
        PRINT 'Employee not found';
    END
END;
GO

EXEC findEmployee 1;
EXEC findEmployee 999;
GO


-- Transactions (Banking DB)
CREATE DATABASE banking;
GO

USE banking;
GO

CREATE TABLE accounts (
    accountID INT PRIMARY KEY,
    holderName VARCHAR(50),
    balance DECIMAL(10, 2)
);
GO

INSERT INTO accounts (accountID, holderName, balance) VALUES
(1, 'Rahul', 10000),
(2, 'Priya', 5000);
GO

SELECT * FROM accounts;
GO

BEGIN TRANSACTION;

UPDATE accounts
SET balance = balance - 10000
WHERE holderName = 'Rahul';

UPDATE accounts
SET balance = balance + 10000
WHERE holderName = 'Priya';

COMMIT TRANSACTION;
-- ROLLBACK TRANSACTION;
GO

SELECT * FROM accounts;
GO
