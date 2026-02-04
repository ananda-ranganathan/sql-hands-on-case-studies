
-- ==========================================================
-- File:        SQL_16.1_Stored_Procedures.sql
-- Topic:       Stored Procedures
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Automate tasks and encapsulate logic using
--              stored procedures.
-- ==========================================================
-- Stored Procedures are precompiled collections of SQL statements
-- that can be executed as a single unit.
-- Benefits:
--   1. Encapsulation of business logic
--   2. Improved performance (precompiled execution plan)
--   3. Security (restrict direct table access)
--   4. Reusability and maintainability
-- ============================================================

-- ============================================================
-- STEP 1: CREATE NEW DATABASE
-- ============================================================
CREATE DATABASE RetailDB;
USE RetailDB;

-- ============================================================
-- STEP 2: CREATE TABLES
-- ============================================================
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- ============================================================
-- STEP 3: INSERT SAMPLE DATA
-- ============================================================
INSERT INTO Customers (CustomerName, Email, City) VALUES
('Alice Johnson', 'alice.j@gmail.com', 'Bangalore'),
('Rahul Mehta', 'rahul.m@gmail.com', 'Mumbai'),
('Sophia Lee', 'sophia.l@gmail.com', 'Delhi');

INSERT INTO Orders (CustomerID, OrderDate, Amount) VALUES
(1, '2024-01-10', 2500.00),
(1, '2024-02-15', 1800.00),
(2, '2024-03-05', 3200.00),
(3, '2024-03-20', 1500.00);

-- ============================================================
-- STEP 4: CREATE STORED PROCEDURE
-- ============================================================
-- Example: Procedure to get all orders for a given CustomerID
DELIMITER //
CREATE PROCEDURE GetCustomerOrders(IN cust_id INT)
BEGIN
    SELECT o.OrderID, o.OrderDate, o.Amount, c.CustomerName
    FROM Orders o
    INNER JOIN Customers c ON o.CustomerID = c.CustomerID
    WHERE o.CustomerID = cust_id;
END //
DELIMITER ;

-- ============================================================
-- STEP 5: EXECUTE STORED PROCEDURE
-- ============================================================
CALL GetCustomerOrders(1);

-- ============================================================
-- STEP 6: ADVANCED PROCEDURE WITH BUSINESS LOGIC
-- ============================================================
-- Example: Procedure to calculate total sales for a city
DELIMITER //
CREATE PROCEDURE GetCitySales(IN city_name VARCHAR(50))
BEGIN
    SELECT c.City, SUM(o.Amount) AS TotalSales
    FROM Orders o
    INNER JOIN Customers c ON o.CustomerID = c.CustomerID
    WHERE c.City = city_name
    GROUP BY c.City;
END //
DELIMITER ;

-- Execute
CALL GetCitySales('Bangalore');
