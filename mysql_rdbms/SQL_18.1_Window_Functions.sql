-- ==========================================================
-- File:        SQL_18.1_Window_Functions.sql
-- Topic:       Window Functions
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Demonstrate ranking, partitioning, and
--              aggregate calculations over defined windows
--              for analytics and reporting use cases.
-- ==========================================================

-- ==============================
-- 1. Create Database & Use It
-- ==============================
CREATE DATABASE RetailAnalytics;
USE RetailAnalytics;

-- ==============================
-- 2. Create Tables
-- ==============================
-- Real-world dataset: Sales transactions in a retail store
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    Product VARCHAR(50),
    Quantity INT,
    Price DECIMAL(10,2),
    SaleDate DATE
);

-- ==============================
-- 3. Insert Sample Data
-- ==============================
INSERT INTO Sales (CustomerID, Product, Quantity, Price, SaleDate) VALUES
(101, 'Laptop', 1, 80000, '2024-01-10'),
(102, 'Mobile', 2, 30000, '2024-01-11'),
(103, 'Headphones', 3, 2000, '2024-01-12'),
(101, 'Mobile', 1, 30000, '2024-01-13'),
(104, 'Laptop', 2, 80000, '2024-01-14'),
(105, 'Tablet', 1, 25000, '2024-01-15'),
(102, 'Laptop', 1, 80000, '2024-01-16'),
(103, 'Tablet', 2, 25000, '2024-01-17'),
(104, 'Headphones', 5, 2000, '2024-01-18'),
(105, 'Mobile', 1, 30000, '2024-01-19');

-- ==============================
-- 4. Window Functions Overview
-- ==============================
-- Window functions allow calculations across sets of rows related to the current row.
-- Types include:
--   ROW_NUMBER(), RANK(), DENSE_RANK(), NTILE()
--   SUM(), AVG(), MIN(), MAX() OVER()
--   LEAD(), LAG(), FIRST_VALUE(), LAST_VALUE()

-- ==============================
-- 5. Queries Demonstrating Window Functions
-- ==============================

-- 5.1 ROW_NUMBER(): Assigns sequential number to rows
SELECT 
    SaleID, CustomerID, Product, Price,
    ROW_NUMBER() OVER (PARTITION BY CustomerID ORDER BY SaleDate) AS RowNum
FROM Sales;

-- Interview Point: ROW_NUMBER is often used for deduplication or pagination.

-- 5.2 RANK(): Assigns rank with gaps for ties
SELECT 
    CustomerID, Product, Price,
    RANK() OVER (PARTITION BY Product ORDER BY Price DESC) AS RankByPrice
FROM Sales;

-- Interview Point: RANK leaves gaps if there are ties.

-- 5.3 DENSE_RANK(): Similar to RANK but no gaps
SELECT 
    CustomerID, Product, Price,
    DENSE_RANK() OVER (PARTITION BY Product ORDER BY Price DESC) AS DenseRankByPrice
FROM Sales;

-- 5.4 NTILE(): Distributes rows into buckets
SELECT 
    CustomerID, Product, Price,
    NTILE(3) OVER (ORDER BY Price DESC) AS PriceBucket
FROM Sales;

-- Interview Point: NTILE is useful for quartiles/percentiles in analytics.

-- 5.5 Aggregate Window Functions
SELECT 
    CustomerID, Product, Quantity, Price,
    SUM(Price) OVER (PARTITION BY CustomerID) AS TotalSpentByCustomer,
    AVG(Price) OVER (PARTITION BY Product) AS AvgPriceByProduct
FROM Sales;

-- 5.6 LEAD() and LAG(): Access next/previous row
SELECT 
    CustomerID, Product, SaleDate,
    LAG(Product) OVER (PARTITION BY CustomerID ORDER BY SaleDate) AS PreviousPurchase,
    LEAD(Product) OVER (PARTITION BY CustomerID ORDER BY SaleDate) AS NextPurchase
FROM Sales;

-- Interview Point: LEAD/LAG are critical for trend analysis and churn prediction.

-- 5.7 FIRST_VALUE() and LAST_VALUE()
SELECT 
    CustomerID, Product, SaleDate,
    FIRST_VALUE(Product) OVER (PARTITION BY CustomerID ORDER BY SaleDate) AS FirstPurchase,
    LAST_VALUE(Product) OVER (PARTITION BY CustomerID ORDER BY SaleDate 
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS LastPurchase
FROM Sales;

-- ==============================
-- 6. Real-World Interview Case Study
-- ==============================
-- Case Study: "Identify the top 2 highest spending customers each month"
-- This tests ROW_NUMBER, SUM OVER, and partitioning logic.

WITH MonthlySpending AS (
    SELECT 
        CustomerID,
        MONTH(SaleDate) AS SaleMonth,
        SUM(Price) AS TotalSpent
    FROM Sales
    GROUP BY CustomerID, MONTH(SaleDate)
)
SELECT 
    SaleMonth, CustomerID, TotalSpent
FROM (
    SELECT 
        SaleMonth, CustomerID, TotalSpent,
        ROW_NUMBER() OVER (PARTITION BY SaleMonth ORDER BY TotalSpent DESC) AS RankWithinMonth
    FROM MonthlySpending
) Ranked
WHERE RankWithinMonth <= 2;

-- Interview Point: This query shows ability to combine GROUP BY with window functions.
-- Recruiters often ask this to test analytical thinking and SQL mastery.
