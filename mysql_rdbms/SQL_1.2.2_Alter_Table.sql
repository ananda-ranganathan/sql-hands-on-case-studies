-- ==========================================================
-- File:        SQL_1.2.2_Alter_Table.sql
-- Topic:       ALTER TABLE Operations
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Show how to modify table structures including
--              adding, dropping, and altering columns.
-- ==========================================================

/* ------------------------------------------------------------
   ABOUT ALTER TABLE:
   ALTER TABLE is used to modify the structure of an existing table.
   Types of ALTER TABLE operations:
     1. ADD a new column
     2. MODIFY an existing column (datatype, size, constraints)
     3. DROP a column
     4. RENAME a column
     5. ADD or DROP constraints (PK, FK, UNIQUE, CHECK)
------------------------------------------------------------ */

/* ------------------------------------------------------------
   INTERVIEW POINTS:
   - ALTER TABLE allows schema evolution without dropping tables.
   - Safe operations: ADD columns (non-breaking).
   - Risky operations: DROP/MODIFY columns (may break apps).
   - Always use DEFAULT values to avoid NULL issues.
   - In production: use migration scripts, backups, rollback plans.
------------------------------------------------------------ */

/* ------------------------------------------------------------
   STEP 1: Create Database and Use It
------------------------------------------------------------ */
CREATE DATABASE RetailDB;
USE RetailDB;

/* ------------------------------------------------------------
   STEP 2: Create Tables
------------------------------------------------------------ */
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

/* ------------------------------------------------------------
   STEP 3: Insert Sample Data
------------------------------------------------------------ */
INSERT INTO Customers (Name, Email, Phone) VALUES
('Alice Johnson', 'alice@example.com', '9876543210'),
('Bob Smith', 'bob@example.com', '9123456789');

INSERT INTO Orders (CustomerID, OrderDate, Amount) VALUES
(1, '2024-01-10', 2500.50),
(2, '2024-01-12', 1800.75);

/* ------------------------------------------------------------
   STEP 4: ALTER TABLE Examples
------------------------------------------------------------ */

-- 1. Add a new column for Customer Address
ALTER TABLE Customers ADD Address VARCHAR(200);

-- 2. Modify Phone column to allow longer international numbers
ALTER TABLE Customers MODIFY Phone VARCHAR(20);

-- 3. Rename column 'Amount' to 'TotalAmount' in Orders
ALTER TABLE Orders RENAME COLUMN Amount TO TotalAmount;

-- 4. Add a CHECK constraint to ensure TotalAmount > 0
ALTER TABLE Orders ADD CONSTRAINT chk_amount CHECK (TotalAmount > 0);

-- 5. Drop Email column if business decides to store emails in CRM instead
ALTER TABLE Customers DROP COLUMN Email;

/* ------------------------------------------------------------
   STEP 5: Real-World Case Study
------------------------------------------------------------ */
/*
Case Study: E-commerce company decides to store customer loyalty points.
Question: How would you update schema without losing existing data?
*/

-- Add LoyaltyPoints column with default value
ALTER TABLE Customers ADD LoyaltyPoints INT DEFAULT 0;

-- Update existing customers with initial points
UPDATE Customers SET LoyaltyPoints = 100 WHERE CustomerID = 1;  -- Alice gets 100 points
UPDATE Customers SET LoyaltyPoints = 50 WHERE CustomerID = 2;   -- Bob gets 50 points

/* ------------------------------------------------------------
   END OF FILE
------------------------------------------------------------ */

