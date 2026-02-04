-- ===============================================================================================
-- File: SQL_9.2.1_Advanced_Indexing.sql
-- Topic: Advanced Indexing in SQL (Clustered, Non-Clustered, Composite, Covering, Filtered)
-- Author: Ananda Ranganathan Harikrishnan
-- Purpose: Demonstrate advanced indexing techniques with real-world datasets, queries, 
--          test cases, and interview case studies for practical learning and recruiter appeal.
--          Cover composite, clustered, and non-clustered, indexing strategies.
-- =================================================================================================

/* ============================================================
   SECTION 1: INTRODUCTION TO INDEXING
   ============================================================
   Indexes improve query performance by reducing the amount of data scanned.
   Types of Indexes:
   1. Clustered Index   - Sorts and stores rows physically in table order.
   2. Non-Clustered     - Separate structure with pointers to data rows.
   3. Composite Index   - Index on multiple columns.
   4. Covering Index    - Includes extra columns to avoid lookups.
   5. Filtered Index    - Index with WHERE condition for selective queries.

   Interview Point:
   - Clustered index defines the physical order of data. Only one per table.
   - Non-clustered indexes can be many, useful for search queries.
   - Composite indexes help when queries filter/sort on multiple columns.
   - Covering indexes reduce expensive lookups.
   - Filtered indexes save space and optimize selective queries.
*/

/* ============================================================
   SECTION 2: DATABASE AND DATASET CREATION
   ============================================================ */

-- Create new database
CREATE DATABASE RetailDB;
USE RetailDB;

-- Create Customers table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    City VARCHAR(50),
    Email VARCHAR(100),
    LoyaltyPoints INT
);

-- Create Orders table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10,2),
    Status VARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Create Products table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

/* ============================================================
   SECTION 3: TEST CASE INSERTIONS
   ============================================================ */

-- Insert Customers
INSERT INTO Customers VALUES
(1, 'Alice Johnson', 'Bangalore', 'alice@example.com', 120),
(2, 'Bob Smith', 'Chennai', 'bob@example.com', 80),
(3, 'Charlie Kumar', 'Mumbai', 'charlie@example.com', 200),
(4, 'Diana Patel', 'Delhi', 'diana@example.com', 50);

-- Insert Products
INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 75000, 20),
(102, 'Smartphone', 'Electronics', 30000, 50),
(103, 'Shoes', 'Fashion', 2000, 100),
(104, 'Watch', 'Accessories', 5000, 40);

-- Insert Orders
INSERT INTO Orders VALUES
(1001, 1, '2024-01-15', 75000, 'Completed'),
(1002, 2, '2024-02-10', 30000, 'Pending'),
(1003, 3, '2024-02-12', 2000, 'Completed'),
(1004, 1, '2024-03-01', 5000, 'Shipped'),
(1005, 4, '2024-03-05', 30000, 'Completed');

/* ============================================================
   SECTION 4: INDEX CREATION
   ============================================================ */

-- Clustered Index (default on PK)
-- Already exists on CustomerID, OrderID, ProductID

-- Non-Clustered Index: Search by City
CREATE NONCLUSTERED INDEX idx_Customers_City ON Customers(City);

-- Composite Index: Search by OrderDate and Status
CREATE NONCLUSTERED INDEX idx_Orders_Date_Status ON Orders(OrderDate, Status);

-- Covering Index: Optimize query fetching OrderDate and Amount
CREATE NONCLUSTERED INDEX idx_Orders_Covering ON Orders(CustomerID) INCLUDE (OrderDate, Amount);

-- Filtered Index: Only Completed Orders
CREATE NONCLUSTERED INDEX idx_Orders_Completed ON Orders(Status) WHERE Status = 'Completed';

/* ============================================================
   SECTION 5: TOPIC QUERIES
   ============================================================ */

-- Query using Non-Clustered Index
SELECT * FROM Customers WHERE City = 'Bangalore';

-- Query using Composite Index
SELECT OrderID, Amount FROM Orders WHERE OrderDate >= '2024-02-01' AND Status = 'Completed';

-- Query using Covering Index
SELECT OrderDate, Amount FROM Orders WHERE CustomerID = 1;

-- Query using Filtered Index
SELECT * FROM Orders WHERE Status = 'Completed';

/* ============================================================
   SECTION 6: REAL-WORLD EXAMPLES
   ============================================================ */

-- Example 1: E-commerce - Find top customers by loyalty points
SELECT Name, LoyaltyPoints FROM Customers ORDER BY LoyaltyPoints DESC;

-- Example 2: Retail - Check stock availability for Electronics
SELECT ProductName, Stock FROM Products WHERE Category = 'Electronics';

-- Example 3: Finance - Monthly sales report
SELECT MONTH(OrderDate) AS Month, SUM(Amount) AS TotalSales
FROM Orders
GROUP BY MONTH(OrderDate);

-- Example 4: Logistics - Pending orders
SELECT OrderID, CustomerID FROM Orders WHERE Status = 'Pending';

-- Example 5: Marketing - Customers in Mumbai for targeted campaign
SELECT Name, Email FROM Customers WHERE City = 'Mumbai';

/* ============================================================
   SECTION 7: INTERVIEW CASE STUDIES
   ============================================================ */

-- Case Study 1:
-- Q: How would you optimize queries for customers in Bangalore?
-- A: Create a non-clustered index on City. Demonstrated with idx_Customers_City.

-- Case Study 2:
-- Q: How do you handle queries filtering by multiple columns?
-- A: Use composite index (OrderDate, Status). Demonstrated with idx_Orders_Date_Status.

-- Case Study 3:
-- Q: How do you avoid expensive lookups when fetching multiple columns?
-- A: Use covering index with INCLUDE clause. Demonstrated with idx_Orders_Covering.

-- Case Study 4:
-- Q: How do you optimize queries for selective conditions?
-- A: Use filtered index. Demonstrated with idx_Orders_Completed.

-- Case Study 5:
-- Q: What’s the difference between clustered and non-clustered indexes?
-- A: Clustered defines physical order of data (only one per table). Non-clustered are separate structures and can be many.

