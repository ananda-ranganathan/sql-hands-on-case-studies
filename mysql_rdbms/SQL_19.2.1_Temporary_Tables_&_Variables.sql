-- ==========================================================
-- File:        SQL_19.2.1_Temporary_Tables_&_Variables.sql
-- Topic:       Temporary Tables and Variables
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Use temporary storage structures and variables
--              for intermediate calculations and workflows.
-- ==========================================================
------------------------------------------------------------
-- SECTION 1: INTRODUCTION
------------------------------------------------------------
-- Temporary Tables:
--   - Exist only during the session/connection.
--   - Types: Local Temporary Tables (#TempTable), Global Temporary Tables (##TempTable).
--   - Useful for intermediate calculations, ETL pipelines, reporting.

-- Variables:
--   - Declared using DECLARE keyword.
--   - Hold single values (scalar variables).
--   - Useful for parameterized queries, loops, and conditional logic.

-- Interview Points:
--   1. Difference between Temp Tables and Table Variables.
--   2. Scope and lifetime of Temp Tables vs Variables.
--   3. Performance considerations: Temp Tables support indexes; Table Variables limited.
--   4. Use cases in real-world ETL, reporting, and transaction handling.

------------------------------------------------------------
-- SECTION 2: CREATE DATABASE & USE
------------------------------------------------------------
CREATE DATABASE RetailDB_TempDemo;
USE RetailDB_TempDemo;

------------------------------------------------------------
-- SECTION 3: CREATE BASE TABLES (REAL-WORLD DATASET)
------------------------------------------------------------
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

------------------------------------------------------------
-- SECTION 4: INSERT TEST CASE DATA
------------------------------------------------------------
INSERT INTO Customers VALUES
(1, 'Alice', 'Bangalore'),
(2, 'Bob', 'Chennai'),
(3, 'Charlie', 'Mumbai'),
(4, 'Diana', 'Delhi');

INSERT INTO Orders VALUES
(101, 1, '2024-01-15', 2500.00),
(102, 2, '2024-02-10', 1800.00),
(103, 1, '2024-03-05', 3200.00),
(104, 3, '2024-03-20', 1500.00),
(105, 4, '2024-04-01', 4000.00);

------------------------------------------------------------
-- SECTION 5: TEMPORARY TABLE EXAMPLES
------------------------------------------------------------
-- Example 1: Local Temporary Table
CREATE TABLE #HighValueOrders (
    OrderID INT,
    CustomerID INT,
    Amount DECIMAL(10,2)
);

INSERT INTO #HighValueOrders
SELECT OrderID, CustomerID, Amount
FROM Orders
WHERE Amount > 2000;

SELECT * FROM #HighValueOrders;

-- Example 2: Global Temporary Table (accessible across sessions)
CREATE TABLE ##CityWiseOrders (
    City VARCHAR(50),
    TotalAmount DECIMAL(10,2)
);

INSERT INTO ##CityWiseOrders
SELECT C.City, SUM(O.Amount)
FROM Orders O
JOIN Customers C ON O.CustomerID = C.CustomerID
GROUP BY C.City;

SELECT * FROM ##CityWiseOrders;

------------------------------------------------------------
-- SECTION 6: VARIABLES EXAMPLES
------------------------------------------------------------
-- Example 3: Using Variables
DECLARE @ThresholdAmount DECIMAL(10,2);
SET @ThresholdAmount = 2000;

SELECT OrderID, CustomerID, Amount
FROM Orders
WHERE Amount > @ThresholdAmount;

-- Example 4: Variable in Aggregation
DECLARE @City VARCHAR(50);
SET @City = 'Bangalore';

SELECT C.CustomerName, SUM(O.Amount) AS TotalSpent
FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID
WHERE C.City = @City
GROUP BY C.CustomerName;

------------------------------------------------------------
-- SECTION 7: REAL-WORLD CASE STUDIES
------------------------------------------------------------
-- Case Study 1: Identify Top Customers (Sales > 3000)
CREATE TABLE #TopCustomers (
    CustomerID INT,
    TotalSpent DECIMAL(10,2)
);

INSERT INTO #TopCustomers
SELECT CustomerID, SUM(Amount)
FROM Orders
GROUP BY CustomerID
HAVING SUM(Amount) > 3000;

SELECT * FROM #TopCustomers;

-- Case Study 2: Monthly Sales Report using Variables
DECLARE @Month INT = 3; -- March
SELECT C.CustomerName, SUM(O.Amount) AS MonthlySales
FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID
WHERE MONTH(O.OrderDate) = @Month
GROUP BY C.CustomerName;

-- Case Study 3: Dynamic Threshold for Fraud Detection
DECLARE @FraudThreshold DECIMAL(10,2) = 3500;
SELECT OrderID, CustomerID, Amount
FROM Orders
WHERE Amount > @FraudThreshold;

-- Case Study 4: Temporary Table for ETL Staging
CREATE TABLE #StagingOrders (
    OrderID INT,
    CustomerID INT,
    Amount DECIMAL(10,2)
);

INSERT INTO #StagingOrders
SELECT OrderID, CustomerID, Amount
FROM Orders
WHERE OrderDate BETWEEN '2024-03-01' AND '2024-03-31';

SELECT * FROM #StagingOrders;

-- Case Study 5: City-Wise High Spenders
DECLARE @MinSpend DECIMAL(10,2) = 2000;
SELECT C.City, C.CustomerName, SUM(O.Amount) AS TotalSpent
FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID
GROUP BY C.City, C.CustomerName
HAVING SUM(O.Amount) > @MinSpend;

------------------------------------------------------------
-- SECTION 8: INTERVIEW CASE STUDIES (DISCUSSION POINTS)
------------------------------------------------------------
-- Q1: When would you prefer a Temp Table over a Table Variable?
--     - Temp Tables: Large datasets, indexing, statistics.
--     - Table Variables: Small datasets, procedural logic.

-- Q2: How do Temp Tables help in ETL pipelines?
--     - Staging intermediate results, cleaning data before final load.

-- Q3: Performance trade-offs?
--     - Temp Tables: Better for joins, large aggregations.
--     - Variables: Lightweight, but limited optimization.

-- Q4: Real-world scenario:
--     - E-commerce: Temp Tables for daily sales aggregation.
--     - Banking: Variables for fraud detection thresholds.

------------------------------------------------------------
-- END OF FILE
------------------------------------------------------------
