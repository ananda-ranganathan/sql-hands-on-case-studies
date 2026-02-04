-- ==================================================================================
-- File:    SQL_12.1_Transactions.sql
-- Topic: 	Transactions in SQL (ACID properties, COMMIT, ROLLBACK, SAVEPOINT)
-- Author:  Ananda Ranganathan Harikrishnan
-- Purpose: Implement COMMIT, ROLLBACK, and ACID properties for reliable operations.
-- ==================================================================================

-- ============================================================
-- INTERVIEW POINTS:
-- 1. Transactions ensure ACID properties: Atomicity, Consistency, Isolation, Durability.
-- 2. COMMIT makes changes permanent, ROLLBACK undoes changes.
-- 3. SAVEPOINT allows partial rollback within a transaction.
-- 4. Isolation levels (READ UNCOMMITTED, READ COMMITTED, REPEATABLE READ, SERIALIZABLE).
-- 5. Real-world use case: Banking systems, E-commerce orders, Inventory management.
-- ============================================================

-- ============================================================
-- STEP 1: Create a real-world dataset (Banking Example)
-- ============================================================

CREATE DATABASE BankDB;
USE BankDB;

-- Customer table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Balance DECIMAL(10,2)
);

-- Transactions log table
CREATE TABLE TransactionsLog (
    TxnID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    TxnType VARCHAR(50),
    Amount DECIMAL(10,2),
    TxnDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- ============================================================
-- STEP 2: Insert sample data
-- ============================================================

INSERT INTO Customers (Name, Balance) VALUES
('Alice', 5000.00),
('Bob', 3000.00),
('Charlie', 7000.00);

-- ============================================================
-- STEP 3: Transaction Example - Money Transfer
-- ============================================================

-- Scenario: Alice transfers 1000 to Bob
-- Interview Point: This must be atomic (either both debit and credit happen, or none).

START TRANSACTION;

-- Debit Alice
UPDATE Customers SET Balance = Balance - 1000 WHERE Name = 'Alice';
INSERT INTO TransactionsLog (CustomerID, TxnType, Amount) 
VALUES ((SELECT CustomerID FROM Customers WHERE Name='Alice'), 'Debit', 1000);

-- Credit Bob
UPDATE Customers SET Balance = Balance + 1000 WHERE Name = 'Bob';
INSERT INTO TransactionsLog (CustomerID, TxnType, Amount) 
VALUES ((SELECT CustomerID FROM Customers WHERE Name='Bob'), 'Credit', 1000);

-- If all good, commit
COMMIT;

-- ============================================================
-- STEP 4: Demonstrate ROLLBACK
-- ============================================================

START TRANSACTION;

-- Try to deduct more than Charlie’s balance
UPDATE Customers SET Balance = Balance - 8000 WHERE Name = 'Charlie';

-- Oops! Invalid transaction, rollback
ROLLBACK;

-- Interview Point: ROLLBACK ensures data integrity.

-- ============================================================
-- STEP 5: Demonstrate SAVEPOINT
-- ============================================================

START TRANSACTION;

-- Deduct 500 from Alice
UPDATE Customers SET Balance = Balance - 500 WHERE Name = 'Alice';
SAVEPOINT deduct500;

-- Deduct 2000 from Bob
UPDATE Customers SET Balance = Balance - 2000 WHERE Name = 'Bob';

-- Rollback only Bob’s deduction
ROLLBACK TO deduct500;

-- Commit Alice’s deduction
COMMIT;

-- ============================================================
-- STEP 6: Queries to verify results
-- ============================================================

-- Check balances
SELECT * FROM Customers;

-- Check transaction logs
SELECT * FROM TransactionsLog;

-- ============================================================
-- INTERVIEW QUESTIONS TO PRACTICE:
-- 1. Explain ACID properties with examples.
-- 2. Difference between COMMIT, ROLLBACK, and SAVEPOINT.
-- 3. Why are transactions critical in banking systems?
-- 4. What happens if a transaction fails midway?
-- 5. How do isolation levels affect concurrency?
-- ============================================================
