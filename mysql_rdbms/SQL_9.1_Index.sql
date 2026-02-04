-- ==========================================================
-- File:        SQL_9.1_Index.sql
-- Topic:       Indexing Basics
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Improve query performance using indexes.
-- ==========================================================

-- INDEX --> Used to fetch the row data easily when dataset with 1000 or millions of records
-- Index will capture wherever UNIQUE Constarints and Primary, Foreign Key have been provided 
-- Not recommanded for all as coloumn as UNIQUE as its create its own table to fecth data faster, so avoid multiple UNIQUE keyword. 
-- Index will create its own logic Tables called BTREE (Binary Trees) one of logic from data structures (RECORD SEARCH SPEED - Binary Search - Time Complexity - logn )
-- To query Index --> SHOW INDEX FROM Table_Name
-- INDEX KEYWORDS - INDEX ; DESCENDING INDEX ; FULLTEXT INDEX 

CREATE DATABASE emp_Index;
USE emp_Index;

-- Branch Table
CREATE TABLE emp_br (
br_id INT PRIMARY KEY AUTO_INCREMENT,
br_name VARCHAR(30) NOT NULL,
br_addr VARCHAR(200) );

DROP TABLE emp_br;

-- MAIN Table
CREATE TABLE emp_main (
emp_id INT PRIMARY KEY AUTO_INCREMENT,
emp_name VARCHAR(30) NOT NULL,
emp_job_desc VARCHAR(20),
emp_salary INT,
br_id INT,
CONSTRAINT rf_branch_id FOREIGN KEY (br_id) REFERENCES emp_br (br_id)
);

-- Inserting values for Branch Table 
INSERT INTO emp_br VALUES(1,"Chennai","16 ABC Road");
INSERT INTO emp_br VALUES(2,"Coimbatore","120 15th Block");
INSERT INTO emp_br VALUES(3,"Mumbai","25 XYZ Road");
INSERT INTO emp_br VALUES(4,"Hydrabad","32 10th Street");

SELECT * FROM emp_br;

-- inserting values for MAIN Table 
INSERT INTO emp_main VALUES(1,'Ram','ADMIN',1000000,2);
INSERT INTO emp_main VALUES(2,'Harini','MANAGER',2500000,2);
INSERT INTO emp_main VALUES(3,'George','SALES',2000000,1);
INSERT INTO emp_main VALUES(4,'Ramya','SALES',1300000,2);
INSERT INTO emp_main VALUES(5,'Meena','HR',2000000,3);
INSERT INTO emp_main VALUES(6,'Ashok','MANAGER',3000000,1);
INSERT INTO emp_main VALUES(7,'Abdul','HR',2000000,1);
INSERT INTO emp_main VALUES(8,'Ramya','ENGINEER',1000000,2);
INSERT INTO emp_main VALUES(9,'Raghu','CEO',8000000,3);
INSERT INTO emp_main VALUES(10,'Arvind','MANAGER',2800000,3);
INSERT INTO emp_main VALUES(11,'Akshay','ENGINEER',1000000,1);
INSERT INTO emp_main VALUES(12,'John','ADMIN',2200000,1);
INSERT INTO emp_main VALUES(13,'Abinaya','ENGINEER',2100000,2);
INSERT INTO emp_main VALUES(14,'Vidya','ADMIN',2200000,NULL);
INSERT INTO emp_main VALUES(15,'Ranjani','ENGINEER',2100000,NULL);

-- To Show INDEXES
SHOW INDEX FROM emp_main;

SELECT * FROM emp_main;

SELECT * FROM emp_br WHERE br_id = 3;
SELECT * FROM emp_main WHERE br_id = 3;

ALTER TABLE emp_main ADD COLUMN emp_pan INT UNIQUE;

UPDATE emp_main 
SET 
    emp_pan = CASE emp_id
        WHEN 1 THEN 1234
        WHEN 2 THEN 2364
        WHEN 3 THEN 1295
        WHEN 4 THEN 1254
        WHEN 5 THEN 1534
        WHEN 6 THEN 5234
        WHEN 7 THEN 4234
        WHEN 8 THEN 1235
        WHEN 9 THEN 1236
        WHEN 10 THEN 5254
        WHEN 11 THEN 7234
        WHEN 12 THEN 1284
        WHEN 13 THEN 1294
        WHEN 14 THEN 4264
        WHEN 15 THEN 9784
	ELSE emp_pan
END;

-- To Create new coloum to INDEX
CREATE INDEX emp_name_index ON emp_main (emp_name);

-- To Drop Index 
ALTER TABLE emp_main
DROP INDEX emp_name_index;

-- To ADD Index 
ALTER TABLE emp_main
ADD INDEX emp_name_index (emp_name);

-- To Show INDEXES
SHOW INDEX FROM emp_main;