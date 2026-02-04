-- ==========================================================
-- File:        SQL_1.2.3_Insert_Update_Delete.sql
-- Topic:       DML Operations (Insert, Update, Delete)
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Practice data manipulation commands with
--              business datasets and interview examples.
-- ==========================================================

/* ------------------------------------------------------------
   ABOUT:
   These are the three fundamental DML (Data Manipulation Language) commands:
   - INSERT: Add new records into a table
   - UPDATE: Modify existing records
   - DELETE: Remove records from a table
------------------------------------------------------------ */

/* ------------------------------------------------------------
   TYPES:
   INSERT:
     1. Insert single row
     2. Insert multiple rows
     3. Insert using SELECT from another table

   UPDATE:
     1. Update single column
     2. Update multiple columns
     3. Conditional update using WHERE

   DELETE:
     1. Delete specific rows (with WHERE)
     2. Delete all rows (without WHERE)
------------------------------------------------------------ */

/* ------------------------------------------------------------
   INTERVIEW POINTS:
   - INSERT adds new data, UPDATE modifies existing data, DELETE removes data.
   - Always use WHERE clause with UPDATE/DELETE to avoid affecting all rows.
   - In production, DELETE is often replaced with "soft delete" (flagging inactive).
   - Transactions (BEGIN/COMMIT/ROLLBACK) are critical to ensure data integrity.
   - Common interview question: Difference between DELETE, TRUNCATE, DROP.
------------------------------------------------------------ */

/* ------------------------------------------------------------
   STEP 1: Create Database and Use It
------------------------------------------------------------ */
CREATE DATABASE CompanyDB;
USE CompanyDB;

/* ------------------------------------------------------------
   STEP 2: Create Tables
------------------------------------------------------------ */
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Department VARCHAR(50),
    Salary DECIMAL(10,2),
    Status VARCHAR(20) DEFAULT 'Active'
);

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY AUTO_INCREMENT,
    DeptName VARCHAR(50),
    Location VARCHAR(50)
);

/* ------------------------------------------------------------
   STEP 3: Insert Sample Data
------------------------------------------------------------ */

-- Insert single row
INSERT INTO Employees (Name, Department, Salary) 
VALUES ('Alice Johnson', 'HR', 50000);

-- Insert multiple rows
INSERT INTO Employees (Name, Department, Salary) VALUES
('Bob Smith', 'Finance', 60000),
('Charlie Brown', 'IT', 70000);

-- Insert into Departments
INSERT INTO Departments (DeptName, Location) VALUES
('HR', 'New York'),
('Finance', 'Chicago'),
('IT', 'San Francisco');

/* ------------------------------------------------------------
   STEP 4: UPDATE Examples
------------------------------------------------------------ */

-- Update single column
UPDATE Employees SET Salary = 55000 WHERE Name = 'Alice Johnson';

-- Update multiple columns
UPDATE Employees 
SET Salary = 65000, Department = 'Operations' 
WHERE Name = 'Bob Smith';

-- Conditional update
UPDATE Employees 
SET Status = 'Inactive' 
WHERE Salary < 60000;

/* ------------------------------------------------------------
   STEP 5: DELETE Examples
------------------------------------------------------------ */

-- Delete specific row
DELETE FROM Employees WHERE Name = 'Charlie Brown';

-- Delete all rows (use with caution!)
-- DELETE FROM Employees;

/* ------------------------------------------------------------
   STEP 6: Real-World Case Study
------------------------------------------------------------ */
/*
Case Study: A company decides to give a 10% salary hike to all IT employees,
but later realizes one employee should be removed due to resignation.
Question: How would you handle this with INSERT, UPDATE, DELETE?
*/

-- Update: Give 10% hike to IT employees
UPDATE Employees 
SET Salary = Salary * 1.10 
WHERE Department = 'IT';

-- Delete: Remove resigned employee
DELETE FROM Employees WHERE Name = 'Charlie Brown';

-- Insert: Add new employee joining IT department
INSERT INTO Employees (Name, Department, Salary) 
VALUES ('David Miller', 'IT', 80000);

/* ------------------------------------------------------------
   END OF FILE
------------------------------------------------------------ */
