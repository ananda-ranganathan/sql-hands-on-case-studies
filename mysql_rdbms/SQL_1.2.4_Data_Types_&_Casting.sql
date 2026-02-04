-- ==========================================================
-- File:        SQL_1.2.4_Data_Types_&_Casting.sql
-- Topic:       Data Types and Casting
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Explore SQL data types and conversion
--              techniques for clean data handling.
-- ==========================================================

-- Step 1: Create Database
CREATE DATABASE RetailDB;
USE RetailDB;

-- Step 2: Create Table with Different Data Types
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,                  -- Numeric ID
    CustomerName VARCHAR(100),               -- String
    ProductName VARCHAR(100),                -- String
    Quantity INT,                            -- Integer
    UnitPrice DECIMAL(10,2),                 -- Decimal for currency
    SaleDate DATE,                           -- Date
    DiscountApplied BIT                      -- Boolean (0 = No, 1 = Yes)
);

-- Step 3: Insert Sample Data
INSERT INTO Sales VALUES
(1, 'Alice Johnson', 'Laptop', 2, 75000.50, '2024-05-10', 1),
(2, 'Bob Smith', 'Smartphone', 1, 35000.00, '2024-05-11', 0),
(3, 'Charlie Brown', 'Headphones', 3, 1500.75, '2024-05-12', 1),
(4, 'Diana Prince', 'Monitor', 2, 12000.00, '2024-05-13', 0);

-- =========================================
-- Topic Queries: Demonstrating Casting
-- =========================================

-- Example 1: Cast DECIMAL to INT (rounds off)
SELECT SaleID, ProductName, UnitPrice, CAST(UnitPrice AS INT) AS Price_Int
FROM Sales;

-- Example 2: Cast DATE to VARCHAR
SELECT SaleID, CustomerName, CAST(SaleDate AS VARCHAR) AS SaleDate_Text
FROM Sales;

-- Example 3: Calculate Total Sale Amount with Casting
SELECT SaleID, ProductName,
       Quantity * UnitPrice AS TotalAmount,
       CAST(Quantity * UnitPrice AS VARCHAR) AS TotalAmount_Text
FROM Sales;

-- Example 4: Convert Boolean to Text
SELECT SaleID, 
       CASE WHEN DiscountApplied = 1 THEN 'Yes' ELSE 'No' END AS DiscountStatus
FROM Sales;

-- =========================================
-- Interview Points (Comment Lines)
-- =========================================
-- 1. Casting ensures compatibility between different data types.
-- 2. CAST is ANSI standard; CONVERT is SQL Server-specific.
-- 3. Common pitfalls: precision loss when casting DECIMAL to INT, 
--    date format issues when casting DATE to VARCHAR.
-- 4. Implicit casting may cause performance issues.
-- 5. Trick Question: Casting a non-numeric string to INT throws an error.

-- =========================================
-- Real-World Case Study (Interview Style)
-- =========================================
-- Case Study: A retail company needs a report showing total sales per customer,
-- but the output must be formatted as text for integration with a legacy system.

SELECT CustomerName,
       SUM(Quantity * UnitPrice) AS TotalSales,
       CAST(SUM(Quantity * UnitPrice) AS VARCHAR) AS TotalSales_Text
FROM Sales
GROUP BY CustomerName;

-- Key Talking Points:
-- - Demonstrates aggregation + casting.
-- - Shows awareness of business needs (legacy system integration).
-- - Highlights data type flexibility in SQL.
