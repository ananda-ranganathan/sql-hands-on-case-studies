-- ==========================================================
-- File:        SQL_13.1_Views.sql
-- Topic:       Views
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Create and manage views for abstraction and
--              simplified query access.
-- =========================================================

-- 1. CREATE BASE TABLES
-- Customers, Products, Orders

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    Quantity INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- 2. INSERT SAMPLE DATA
-- Real-world style dataset

INSERT INTO Customers VALUES
(1, 'Alice Johnson', 'alice@mail.com', 'Bangalore'),
(2, 'Ravi Kumar', 'ravi@mail.com', 'Chennai'),
(3, 'Sophia Lee', 'sophia@mail.com', 'Mumbai');

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 75000),
(102, 'Smartphone', 'Electronics', 30000),
(103, 'Office Chair', 'Furniture', 8000);

INSERT INTO Orders VALUES
(1001, 1, 101, 1, '2024-01-15'),
(1002, 2, 102, 2, '2024-02-10'),
(1003, 3, 103, 5, '2024-02-20'),
(1004, 1, 102, 1, '2024-03-05');

-- ============================================================
-- 3. CREATE VIEWS
-- ============================================================

-- View 1: Customer Orders Summary
CREATE VIEW CustomerOrders AS
SELECT c.Name, c.City, o.OrderID, p.ProductName, o.Quantity, p.Price,
       (o.Quantity * p.Price) AS TotalAmount, o.OrderDate
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN Products p ON o.ProductID = p.ProductID;

-- View 2: High Value Orders (> 50,000)
CREATE VIEW HighValueOrders AS
SELECT Name, ProductName, TotalAmount, OrderDate
FROM CustomerOrders
WHERE TotalAmount > 50000;

-- View 3: Sales by City
CREATE VIEW SalesByCity AS
SELECT City, SUM(TotalAmount) AS CitySales
FROM CustomerOrders
GROUP BY City;

-- ============================================================
-- 4. QUERYING VIEWS
-- ============================================================

-- Example Queries
SELECT * FROM CustomerOrders;
SELECT * FROM HighValueOrders;
SELECT * FROM SalesByCity;

-- ============================================================
-- 5. INTERVIEW POINTS
-- ============================================================

-- Q1: What is a View?
-- A virtual table based on the result of a query. It does not store data physically.

-- Q2: Why use Views?
-- - Simplify complex queries
-- - Provide security (restrict columns/rows)
-- - Reusability and abstraction
-- - Logical data independence

-- Q3: Types of Views?
-- - Simple View (single table, no functions)
-- - Complex View (joins, group by, functions)

-- Q4: Can we update data through Views?
-- - Yes, if View is based on a single table without aggregates/joins.
-- - No, if View has GROUP BY, DISTINCT, aggregate functions, or multiple tables.

-- Q5: Difference between View and Table?
-- - Table stores data physically.
-- - View is a saved query (virtual table).

-- ============================================================
-- 6. REAL-WORLD CASE STUDY (Interview Style)
-- ============================================================

-- Case Study: E-commerce company wants to analyze sales.
-- Problem: Management wants to know "Top 3 cities by sales revenue"
-- Solution: Use SalesByCity View.

SELECT City, CitySales
FROM SalesByCity
ORDER BY CitySales DESC
LIMIT 3;

-- Interview Discussion:
-- - Candidate should explain why Views are useful here:
--   * Abstracts complex joins
--   * Provides reusable logic
--   * Helps business users query without knowing schema
-- - Bonus: Mention indexing materialized views for performance.
