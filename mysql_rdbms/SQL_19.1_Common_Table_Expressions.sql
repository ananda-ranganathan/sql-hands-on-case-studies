-- ==========================================================
-- File:        SQL_19.1_Common_Table_Expressions.sql
-- Topic:       Common Table Expressions (CTEs)
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Simplify complex queries using CTEs for
--              readability, modularity, and interview prep.
-- ==========================================================

/* ------------------------------------------------------------
   SECTION 1: Concept Overview
   ------------------------------------------------------------
   - A Common Table Expression (CTE) is a temporary result set
     defined within the execution scope of a single query.
   - Syntax:
       WITH cte_name AS (
           SELECT ...
       )
       SELECT * FROM cte_name;

   Types:
   1. Non-Recursive CTE: Simplifies complex queries.
   2. Recursive CTE: Calls itself until a termination condition
      is met (useful for hierarchical data or sequences).
------------------------------------------------------------ */

-- Step 1: Create and use database
CREATE DATABASE RetailDB;
USE RetailDB;

-- Step 2: Create tables
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Step 3: Insert sample data
INSERT INTO Customers VALUES
(1, 'Alice', 'Bangalore'),
(2, 'Bob', 'Mumbai'),
(3, 'Charlie', 'Delhi');

INSERT INTO Orders VALUES
(101, 1, '2024-01-10', 2500.00),
(102, 1, '2024-02-15', 1800.00),
(103, 2, '2024-03-05', 3200.00),
(104, 3, '2024-03-20', 1500.00),
(105, 3, '2024-04-01', 2200.00);

-- ============================================================
-- SECTION 2: Non-Recursive CTE Example
-- ============================================================
-- Business Question: Find customers with total spend > 3000

WITH CustomerSpend AS (
    SELECT c.CustomerID, c.Name, SUM(o.Amount) AS TotalSpend
    FROM Customers c
    JOIN Orders o ON c.CustomerID = o.CustomerID
    GROUP BY c.CustomerID, c.Name
)
SELECT * FROM CustomerSpend WHERE TotalSpend > 3000;

-- ============================================================
-- SECTION 3: Recursive CTE Example
-- ============================================================
-- Business Question: Generate a sequence of dates for reporting

WITH DateSeries AS (
    SELECT CAST('2024-01-01' AS DATE) AS ReportDate
    UNION ALL
    SELECT DATEADD(DAY, 1, ReportDate)
    FROM DateSeries
    WHERE ReportDate < '2024-01-10'
)
SELECT * FROM DateSeries;

-- ============================================================
-- SECTION 4: Real-World Case Study
-- ============================================================
/*
Case Study:
"You are working for a retail company. Management wants a report
of customers who have spent more than ₹3000 in total purchases.
Additionally, they want a daily sequence of dates for January 2024
to track sales trends. How would you solve this?"

Approach:
1. Use Non-Recursive CTE (CustomerSpend) to calculate total spend.
2. Use Recursive CTE (DateSeries) to generate a calendar table.
3. Join DateSeries with Orders to analyze daily sales.
*/

WITH CustomerSpend AS (
    SELECT c.CustomerID, c.Name, SUM(o.Amount) AS TotalSpend
    FROM Customers c
    JOIN Orders o ON c.CustomerID = o.CustomerID
    GROUP BY c.CustomerID, c.Name
),
DateSeries AS (
    SELECT CAST('2024-01-01' AS DATE) AS ReportDate
    UNION ALL
    SELECT DATEADD(DAY, 1, ReportDate)
    FROM DateSeries
    WHERE ReportDate < '2024-01-31'
)
SELECT ds.ReportDate, SUM(o.Amount) AS DailySales
FROM DateSeries ds
LEFT JOIN Orders o ON ds.ReportDate = o.OrderDate
GROUP BY ds.ReportDate
ORDER BY ds.ReportDate;

-- ============================================================
-- SECTION 5: Interview Points
-- ============================================================
/*
Q1: Why use CTEs instead of subqueries?
    - Improves readability and maintainability.
    - Allows reuse of result sets within the same query.

Q2: Difference between CTE and Temp Table?
    - CTE exists only during query execution.
    - Temp Tables persist for session and can be indexed.

Q3: Recursive CTE use cases?
    - Hierarchical data (org charts, category trees).
    - Generating sequences (dates, numbers).

Q4: Performance considerations?
    - CTEs improve clarity, not performance by default.
    - Query optimizer treats them like inline views.
*/
