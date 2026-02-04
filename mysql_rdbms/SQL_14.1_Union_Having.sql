-- ==========================================================
-- File:        SQL_14.1_Union_Having.sql
-- Topic:       UNION and HAVING
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Combine query results and filter aggregated
--              data using HAVING.
-- ==========================================================

-- ============================================================
-- 1. REAL-WORLD DATASET CREATION
-- ============================================================

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderAmount DECIMAL(10,2),
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- ============================================================
-- 2. INSERTIONS (Sample Data)
-- ============================================================

INSERT INTO Customers VALUES (1, 'Alice', 'Bangalore');
INSERT INTO Customers VALUES (2, 'Bob', 'Mumbai');
INSERT INTO Customers VALUES (3, 'Charlie', 'Delhi');
INSERT INTO Customers VALUES (4, 'David', 'Bangalore');
INSERT INTO Customers VALUES (5, 'Eva', 'Chennai');

INSERT INTO Orders VALUES (101, 1, 5000.00, '2024-01-15');
INSERT INTO Orders VALUES (102, 2, 1500.00, '2024-02-10');
INSERT INTO Orders VALUES (103, 1, 2000.00, '2024-02-20');
INSERT INTO Orders VALUES (104, 3, 7000.00, '2024-03-05');
INSERT INTO Orders VALUES (105, 4, 3000.00, '2024-03-15');
INSERT INTO Orders VALUES (106, 5, 1000.00, '2024-04-01');
INSERT INTO Orders VALUES (107, 2, 2500.00, '2024-04-10');
INSERT INTO Orders VALUES (108, 3, 4000.00, '2024-04-20');

-- ============================================================
-- 3. TOPIC QUERIES: UNION vs UNION ALL
-- ============================================================

-- UNION: removes duplicates
SELECT City AS Location
FROM Customers
UNION
SELECT City AS Location
FROM Customers;

-- UNION ALL: keeps duplicates
SELECT City AS Location
FROM Customers
UNION ALL
SELECT City AS Location
FROM Customers;

-- Example: Combine customer names and cities into one list
SELECT CustomerName AS Info
FROM Customers
UNION
SELECT City AS Info
FROM Customers;

-- Same with UNION ALL (duplicates retained)
SELECT CustomerName AS Info
FROM Customers
UNION ALL
SELECT City AS Info
FROM Customers;

-- ============================================================
-- 4. TOPIC QUERIES: HAVING
-- ============================================================

-- Customers whose total order amount > 5000
SELECT c.CustomerName, SUM(o.OrderAmount) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerName
HAVING SUM(o.OrderAmount) > 5000;

-- Cities with more than 1 customer
SELECT City, COUNT(*) AS NumCustomers
FROM Customers
GROUP BY City
HAVING COUNT(*) > 1;

-- ============================================================
-- 5. REAL-WORLD INTERVIEW CASE STUDY
-- ============================================================

-- Case: Premium customers = spent > 5000 OR live in Bangalore
-- Using UNION
SELECT c.CustomerName, SUM(o.OrderAmount) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerName
HAVING SUM(o.OrderAmount) > 5000

UNION

SELECT CustomerName, NULL AS TotalSpent
FROM Customers
WHERE City = 'Bangalore';

-- Same Case: Using UNION ALL (to keep duplicates if a customer qualifies both ways)
SELECT c.CustomerName, SUM(o.OrderAmount) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerName
HAVING SUM(o.OrderAmount) > 5000

UNION ALL

SELECT CustomerName, NULL AS TotalSpent
FROM Customers
WHERE City = 'Bangalore';

-- ============================================================
-- INTERVIEW DISCUSSION POINTS
-- ============================================================
-- 1. UNION removes duplicates, UNION ALL keeps them.
-- 2. WHERE filters rows before grouping, HAVING filters groups after aggregation.
-- 3. UNION ALL is faster (no duplicate check), but may inflate results.
-- 4. Real-world usage: loyalty program eligibility, reporting across multiple criteria.
-- 5. Edge cases: customers qualifying under both conditions → UNION ALL shows both.
