
-- ==========================================================
-- File:        SQL_15.1_Case_Statement.sql
-- Topic:       CASE Statement
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Implement conditional logic in queries for
--              flexible reporting.
-- ==========================================================

-- ============================================================
-- 1. Create a real-world dataset: Employee Sales Performance
-- ============================================================

CREATE TABLE EmployeeSales (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Department VARCHAR(50),
    MonthlySales DECIMAL(10,2),
    Region VARCHAR(50)
);

-- ============================================================
-- 2. Insert sample real-world data
-- ============================================================

INSERT INTO EmployeeSales (EmpID, EmpName, Department, MonthlySales, Region) VALUES
(101, 'Arjun Mehta', 'Electronics', 120000.00, 'North'),
(102, 'Priya Nair', 'Clothing', 45000.00, 'South'),
(103, 'Ravi Kumar', 'Electronics', 80000.00, 'East'),
(104, 'Sneha Iyer', 'Furniture', 30000.00, 'West'),
(105, 'Vikram Singh', 'Clothing', 95000.00, 'North'),
(106, 'Meera Joshi', 'Furniture', 150000.00, 'South'),
(107, 'Karan Patel', 'Electronics', 20000.00, 'West'),
(108, 'Divya Sharma', 'Clothing', 70000.00, 'East');

-- ============================================================
-- 3. Topic Queries: Using CASE Statement
-- ============================================================

-- Example 1: Categorize employees based on sales performance
SELECT EmpID, EmpName, Department, MonthlySales,
       CASE 
           WHEN MonthlySales >= 100000 THEN 'Top Performer'
           WHEN MonthlySales BETWEEN 50000 AND 99999 THEN 'Average Performer'
           ELSE 'Needs Improvement'
       END AS PerformanceCategory
FROM EmployeeSales;

-- Example 2: Apply conditional bonus logic
SELECT EmpID, EmpName, Department, MonthlySales,
       CASE 
           WHEN MonthlySales >= 100000 THEN MonthlySales * 0.10  -- 10% bonus
           WHEN MonthlySales BETWEEN 50000 AND 99999 THEN MonthlySales * 0.05  -- 5% bonus
           ELSE 0
       END AS BonusAmount
FROM EmployeeSales;

-- Example 3: Region-based incentive
SELECT EmpID, EmpName, Region, MonthlySales,
       CASE Region
           WHEN 'North' THEN 'Free Travel Voucher'
           WHEN 'South' THEN 'Gym Membership'
           WHEN 'East' THEN 'Shopping Coupons'
           ELSE 'No Incentive'
       END AS Incentive
FROM EmployeeSales;

-- ============================================================
-- 4. Real-World Interview Case Study
-- ============================================================

-- Case Study Question:
-- "A company wants to classify employees into salary bands and 
-- calculate their yearly bonus based on performance. 
-- How would you use CASE to solve this?"

-- Solution:
SELECT EmpID, EmpName, Department, MonthlySales,
       CASE 
           WHEN MonthlySales >= 100000 THEN 'High Band'
           WHEN MonthlySales BETWEEN 50000 AND 99999 THEN 'Mid Band'
           ELSE 'Low Band'
       END AS SalaryBand,
       CASE 
           WHEN MonthlySales >= 100000 THEN MonthlySales * 0.15  -- 15% yearly bonus
           WHEN MonthlySales BETWEEN 50000 AND 99999 THEN MonthlySales * 0.08  -- 8% yearly bonus
           ELSE MonthlySales * 0.03  -- 3% yearly bonus
       END AS YearlyBonus
FROM EmployeeSales;
