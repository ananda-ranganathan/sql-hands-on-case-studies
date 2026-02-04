-- ==========================================================
-- File:        SQL_20.1_Query_Optimization.sql
-- Topic:       Query Optimization
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Apply indexing, execution plans, and query
--              tuning techniques to improve performance.
-- ==========================================================
-- SECTION 1: CREATE DATABASE AND USE IT
------------------------------------------------------------
CREATE DATABASE RetailDB_Optimization;
USE RetailDB_Optimization;

------------------------------------------------------------
-- SECTION 2: DATASET CREATION (REAL-WORLD: Retail Business)
------------------------------------------------------------
-- Tables: Customers, Products, Orders, OrderDetails

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    City VARCHAR(50),
    Email VARCHAR(100),
    CreatedAt DATE
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    OrderDate DATE,
    Status VARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

------------------------------------------------------------
-- SECTION 3: INSERTIONS (REAL-WORLD DATA)
------------------------------------------------------------
INSERT INTO Customers (Name, City, Email, CreatedAt) VALUES
('Alice Johnson', 'Bangalore', 'alice@example.com', '2023-01-10'),
('Ravi Kumar', 'Chennai', 'ravi@example.com', '2023-02-15'),
('Maria Lopez', 'Mumbai', 'maria@example.com', '2023-03-20');

INSERT INTO Products (ProductName, Category, Price, Stock) VALUES
('Laptop', 'Electronics', 75000, 20),
('Smartphone', 'Electronics', 30000, 50),
('Desk Chair', 'Furniture', 5000, 100),
('Notebook', 'Stationery', 50, 500);

INSERT INTO Orders (CustomerID, OrderDate, Status) VALUES
(1, '2023-04-01', 'Completed'),
(2, '2023-04-05', 'Pending'),
(3, '2023-04-10', 'Completed');

INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES
(1, 1, 1),   -- Alice bought Laptop
(1, 4, 10),  -- Alice bought Notebooks
(2, 2, 2),   -- Ravi bought Smartphones
(3, 3, 1);   -- Maria bought Desk Chair

------------------------------------------------------------
-- SECTION 4: QUERY OPTIMIZATION TOPICS & TYPES
------------------------------------------------------------
-- 1. Index Optimization
-- 2. Joins Optimization
-- 3. Subquery vs CTE Optimization
-- 4. Aggregation Optimization
-- 5. Execution Plan Analysis

-- Example: Create Indexes
CREATE INDEX idx_customer_city ON Customers(City);
CREATE INDEX idx_product_category ON Products(Category);

------------------------------------------------------------
-- SECTION 5: TOPIC QUERIES WITH OPTIMIZATION
------------------------------------------------------------

-- Query 1: Find all completed orders with customer details
-- Interview Point: Use JOIN instead of subquery for better performance
SELECT o.OrderID, c.Name, c.City, o.OrderDate
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
WHERE o.Status = 'Completed';

-- Query 2: Aggregate - Total sales per product
-- Optimization: Use GROUP BY with indexed columns
SELECT p.ProductName, SUM(od.Quantity) AS TotalSold
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductName;

-- Query 3: Subquery vs CTE
-- Interview Point: CTE improves readability and sometimes performance
WITH SalesCTE AS (
    SELECT o.OrderID, SUM(od.Quantity * p.Price) AS OrderValue
    FROM Orders o
    JOIN OrderDetails od ON o.OrderID = od.OrderID
    JOIN Products p ON od.ProductID = p.ProductID
    GROUP BY o.OrderID
)
SELECT * FROM SalesCTE WHERE OrderValue > 50000;

-- Query 4: Using EXISTS for optimization
-- Interview Point: EXISTS is faster than IN for large datasets
SELECT Name, City
FROM Customers c
WHERE EXISTS (
    SELECT 1 FROM Orders o WHERE o.CustomerID = c.CustomerID AND o.Status = 'Completed'
);

------------------------------------------------------------
-- SECTION 6: MULTI-SCENARIO REAL-WORLD EXAMPLES
------------------------------------------------------------

-- Scenario 1: Top 2 customers by spending
SELECT c.Name, SUM(od.Quantity * p.Price) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY c.Name
ORDER BY TotalSpent DESC
LIMIT 2;

-- Scenario 2: Products running low on stock (< 10 units)
SELECT ProductName, Stock
FROM Products
WHERE Stock < 10;

-- Scenario 3: Monthly sales trend
SELECT MONTH(OrderDate) AS Month, SUM(od.Quantity * p.Price) AS MonthlySales
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY MONTH(OrderDate)
ORDER BY Month;

------------------------------------------------------------
-- SECTION 7: INTERVIEW CASE STUDIES
------------------------------------------------------------

-- Case Study 1:
-- Q: How would you optimize a query that retrieves customers with orders above 1 lakh?
-- A: Use indexed joins, CTE for clarity, and avoid correlated subqueries.

WITH HighValueOrders AS (
    SELECT o.CustomerID, SUM(od.Quantity * p.Price) AS TotalValue
    FROM Orders o
    JOIN OrderDetails od ON o.OrderID = od.OrderID
    JOIN Products p ON od.ProductID = p.ProductID
    GROUP BY o.CustomerID
)
SELECT c.Name, c.City, h.TotalValue
FROM Customers c
JOIN HighValueOrders h ON c.CustomerID = h.CustomerID
WHERE h.TotalValue > 100000;

-- Case Study 2:
-- Q: Difference between EXISTS and IN in optimization?
-- A: EXISTS stops at first match (efficient for large datasets), IN scans all values.

-- Case Study 3:
-- Q: How do indexes improve query performance?
-- A: Indexes reduce full table scans, speeding up WHERE, JOIN, and GROUP BY clauses.

------------------------------------------------------------
-- END OF FILE
------------------------------------------------------------
