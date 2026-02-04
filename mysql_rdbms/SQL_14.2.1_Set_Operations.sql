-- ============================================================
-- File: SQL_22.1_Set_Operations.sql
-- Topic: SQL Set Operations (UNION, UNION ALL, INTERSECT, EXCEPT)
-- Author: Ananda Ranganathan Harikrishnan
-- Purpose: Demonstrate SQL Set Operations with real-world datasets,
--          recruiter-ready queries, interview points, and case study.
-- README-style summary:
--   This script introduces SQL Set Operations, explains their types,
--   creates a sample database with tables and data, and runs queries
--   to showcase UNION, UNION ALL, INTERSECT, and EXCEPT. Includes
--   interview points and a real-world case study for practical context.
-- ============================================================

-- ============================================================
-- 📌 TOPIC OVERVIEW: SQL Set Operations
-- ============================================================
-- Set operations allow combining results from multiple SELECT queries.
-- Types:
--   1. UNION       → Combines results, removes duplicates.
--   2. UNION ALL   → Combines results, keeps duplicates.
--   3. INTERSECT   → Returns common rows between queries.
--   4. EXCEPT      → Returns rows from first query not in second.
--
-- Interview Points:
--   - UNION vs UNION ALL → UNION removes duplicates, UNION ALL keeps them.
--   - INTERSECT and EXCEPT are not supported in all RDBMS (e.g., MySQL lacks them).
--   - Columns must be same number and compatible data types across queries.
--   - ORDER BY applies only once at the end of the combined query.
-- ============================================================

-- ============================================================
-- 📌 STEP 1: Create Database and Use It
-- ============================================================
CREATE DATABASE IF NOT EXISTS RetailDB;
USE RetailDB;

-- ============================================================
-- 📌 STEP 2: Create Tables
-- ============================================================
-- Two tables representing customers from Online and Store channels.

CREATE TABLE IF NOT EXISTS OnlineCustomers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS StoreCustomers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Phone VARCHAR(20)
);

-- ============================================================
-- 📌 STEP 3: Insert Sample Data
-- ============================================================
INSERT INTO OnlineCustomers (CustomerID, CustomerName, Email) VALUES
(1, 'Alice', 'alice@email.com'),
(2, 'Bob', 'bob@email.com'),
(3, 'Charlie', 'charlie@email.com'),
(4, 'David', 'david@email.com');

INSERT INTO StoreCustomers (CustomerID, CustomerName, Phone) VALUES
(3, 'Charlie', '999-111-2222'),
(4, 'David', '888-222-3333'),
(5, 'Eva', '777-333-4444'),
(6, 'Frank', '666-444-5555');

-- ============================================================
-- 📌 STEP 4: Topic Queries (Set Operations)
-- ============================================================

-- 1. UNION → All unique customers across Online and Store
SELECT CustomerName FROM OnlineCustomers
UNION
SELECT CustomerName FROM StoreCustomers;

-- 2. UNION ALL → All customers including duplicates
SELECT CustomerName FROM OnlineCustomers
UNION ALL
SELECT CustomerName FROM StoreCustomers;

-- 3. INTERSECT → Customers present in both Online and Store
-- (Note: Works in SQL Server, Oracle, PostgreSQL. Not in MySQL.)
SELECT CustomerName FROM OnlineCustomers
INTERSECT
SELECT CustomerName FROM StoreCustomers;

-- 4. EXCEPT → Customers in Online but not in Store
SELECT CustomerName FROM OnlineCustomers
EXCEPT
SELECT CustomerName FROM StoreCustomers;

-- ============================================================
-- 📌 STEP 5: Real-World Case Study (Interview Example)
-- ============================================================
-- Case Study: A retail company wants to identify customers who shop
-- both online and in-store, and also those exclusive to each channel.
-- Question: "How would you use SQL set operations to find overlap
-- and exclusivity in customer bases?"

-- Common Customers (Overlap)
SELECT CustomerName FROM OnlineCustomers
INTERSECT
SELECT CustomerName FROM StoreCustomers;

-- Exclusive Online Customers
SELECT CustomerName FROM OnlineCustomers
EXCEPT
SELECT CustomerName FROM StoreCustomers;

-- Exclusive Store Customers
SELECT CustomerName FROM StoreCustomers
EXCEPT
SELECT CustomerName FROM OnlineCustomers;

-- Interview Point:
--   This demonstrates how businesses can segment customers by channel.
--   Useful for marketing strategies, loyalty programs, and personalized offers.
-- ============================================================

-- END OF FILE
