/* ============================================================

-- File:        SQL_17.1_Triggers.sql
-- Topic:       Triggers
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Define automatic actions on data changes for
--              auditing and enforcement.
   ============================================================
   A Trigger is a stored procedure in SQL that automatically 
   executes when a specified event occurs in a table or view.
   Common events: INSERT, UPDATE, DELETE.
   ============================================================ */

/* ============================================================
   TYPES OF TRIGGERS
   ============================================================
   1. BEFORE Trigger  - Executes before the event.
   2. AFTER Trigger   - Executes after the event.
   3. INSTEAD OF      - Used mainly with Views, replaces the action.
   ============================================================ */

/* ============================================================
   INTERVIEW POINTS
   ============================================================
   - Triggers enforce business rules automatically.
   - Difference between Trigger and Stored Procedure:
       * Trigger executes automatically, Procedure is called manually.
   - Can be used for auditing (logging changes).
   - Avoid overuse: may cause performance overhead.
   - Multiple triggers can exist on the same table/event.
   ============================================================ */

/* ============================================================
   REAL-WORLD EXAMPLE: BANKING SYSTEM
   ============================================================
   Scenario: We want to log every transaction (INSERT) into a 
   separate audit table for compliance.
   ============================================================ */

/* Step 1: Create Database */
CREATE DATABASE BankDB;
USE BankDB;

/* Step 2: Create Tables */
CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Balance DECIMAL(10,2)
);

CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY AUTO_INCREMENT,
    AccountID INT,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(10), -- 'DEPOSIT' or 'WITHDRAW'
    TransactionDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
);

CREATE TABLE Transaction_Audit (
    AuditID INT PRIMARY KEY AUTO_INCREMENT,
    TransactionID INT,
    AccountID INT,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(10),
    ActionTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

/* Step 3: Insert Sample Data */
INSERT INTO Accounts VALUES (1, 'Alice', 5000.00);
INSERT INTO Accounts VALUES (2, 'Bob', 3000.00);

/* Step 4: Create Trigger */
DELIMITER $$
CREATE TRIGGER after_transaction_insert
AFTER INSERT ON Transactions
FOR EACH ROW
BEGIN
    INSERT INTO Transaction_Audit (TransactionID, AccountID, Amount, TransactionType)
    VALUES (NEW.TransactionID, NEW.AccountID, NEW.Amount, NEW.TransactionType);
END$$
DELIMITER ;

/* Step 5: Insert Transactions */
INSERT INTO Transactions (AccountID, Amount, TransactionType) VALUES (1, 1000.00, 'DEPOSIT');
INSERT INTO Transactions (AccountID, Amount, TransactionType) VALUES (2, 500.00, 'WITHDRAW');

/* Step 6: Queries */
-- Check Accounts
SELECT * FROM Accounts;

-- Check Transactions
SELECT * FROM Transactions;

-- Check Audit Table (Trigger Output)
SELECT * FROM Transaction_Audit;
