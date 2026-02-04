-- ==========================================================
-- File:        SQL_7.2.1_Advanced_Joins.sql
-- Topic:       Advanced Joins
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Explore CROSS JOIN, SELF JOIN, and complex
--              multi-table join scenarios.
-- ==========================================================

/* ============================================================
   SECTION 1: INTRODUCTION TO ADVANCED JOINS
   ============================================================
   Joins are used to combine rows from two or more tables 
   based on related columns. Advanced joins go beyond simple 
   INNER JOINs and include:
   - INNER JOIN: Matches rows with common keys in both tables
   - LEFT JOIN: All rows from left table + matching rows from right
   - RIGHT JOIN: All rows from right table + matching rows from left
   - FULL OUTER JOIN: All rows from both tables, matched or not
   - CROSS JOIN: Cartesian product of both tables
   - SELF JOIN: Joining a table with itself
   - NATURAL JOIN: Implicit join on columns with same name
   - USING clause: Explicit join on specific column(s)
   Interview Point: Recruiters often test JOINs with business cases 
   like customer orders, employee hierarchy, or missing data handling.
*/

/* ============================================================
   SECTION 2: CREATE DATABASE AND TABLES
   ============================================================ */

CREATE DATABASE RetailDB;
USE RetailDB;

-- Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50)
);

-- Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);

-- OrderDetails Table (Many-to-Many between Orders and Products)
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

/* ============================================================
   SECTION 3: INSERT SAMPLE DATA
   ============================================================ */

-- Insert Customers
INSERT INTO Customers VALUES
(1, 'Alice Johnson', 'Bangalore'),
(2, 'Ravi Kumar', 'Chennai'),
(3, 'Maria Lopez', 'Mumbai'),
(4, 'John Smith', 'Delhi');

-- Insert Orders
INSERT INTO Orders VALUES
(101, 1, '2024-01-15', 2500.00),
(102, 2, '2024-02-10', 1800.00),
(103, 1, '2024-03-05', 3200.00),
(104, 3, '2024-03-20', 1500.00);

-- Insert Products
INSERT INTO Products VALUES
(201, 'Laptop', 'Electronics', 70000.00),
(202, 'Mobile Phone', 'Electronics', 30000.00),
(203, 'Headphones', 'Accessories', 2000.00),
(204, 'Office Chair', 'Furniture', 8000.00);

-- Insert OrderDetails
INSERT INTO OrderDetails VALUES
(1001, 101, 201, 1),
(1002, 101, 203, 2),
(1003, 102, 202, 1),
(1004, 103, 204, 3),
(1005, 104, 203, 1);

/* ============================================================
   SECTION 4: ADVANCED JOIN QUERIES
   ============================================================ */

-- INNER JOIN: Customers with their Orders
SELECT c.CustomerName, o.OrderID, o.Amount
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID;

-- LEFT JOIN: All Customers, even those without Orders
SELECT c.CustomerName, o.OrderID, o.Amount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- RIGHT JOIN: All Orders, even if Customer missing
SELECT c.CustomerName, o.OrderID, o.Amount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- FULL OUTER JOIN: Customers and Orders (all records)
-- Note: Some SQL engines use UNION of LEFT + RIGHT JOIN
SELECT c.CustomerName, o.OrderID, o.Amount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerName, o.OrderID, o.Amount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- CROSS JOIN: All possible combinations of Customers and Products
SELECT c.CustomerName, p.ProductName
FROM Customers c
CROSS JOIN Products p;

-- SELF JOIN: Customers in same city
SELECT a.CustomerName AS Customer1, b.CustomerName AS Customer2, a.City
FROM Customers a
INNER JOIN Customers b ON a.City = b.City AND a.CustomerID <> b.CustomerID;

-- JOIN with USING clause: Orders and OrderDetails
SELECT o.OrderID, p.ProductName, od.Quantity
FROM Orders o
JOIN OrderDetails od USING (OrderID)
JOIN Products p USING (ProductID);

/* ============================================================
   SECTION 5: INTERVIEW CASE STUDY
   ============================================================
   Case Study: "Find the top 2 customers by total purchase amount 
   including product details."
   Interview Point: Tests ability to combine multiple joins, 
   aggregation, and ranking.
*/

-- Step 1: Calculate total purchase per customer
SELECT c.CustomerName, SUM(o.Amount) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerName
ORDER BY TotalSpent DESC
LIMIT 2;

-- Step 2: Show product details for these top customers
SELECT c.CustomerName, p.ProductName, od.Quantity, p.Price
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE c.CustomerName IN (
    SELECT c.CustomerName
    FROM Customers c
    JOIN Orders o ON c.CustomerID = o.CustomerID
    GROUP BY c.CustomerName
    ORDER BY SUM(o.Amount) DESC
    LIMIT 2
);

-- Interview Discussion Points:
-- 1. Why use JOINs instead of subqueries? (Performance, readability)
-- 2. How to handle missing data? (LEFT JOIN, COALESCE)
-- 3. How to optimize JOINs? (Indexes on foreign keys)
-- 4. Real-world: E-commerce platforms use JOINs to link customers, orders, and products.
