-- ==========================================================
-- File:        SQL_10.1_On_Delete.sql
-- Topic:       ON DELETE Actions
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Demonstrate cascading and restricting delete
--              operations in relational models.
-- ==========================================================

-- SQL workbench not allow to delete foreign key that referencing to the column., as it says in error response (Foreign key Constraints will be failed., 
-- in branch table2, if try to delete record which referenced to main table , it meaningless)
-- ON DELETE , whenever providing the forerign key in MAIN TABLE must specify the ON-DELETE keyword atlast of reference line query as MAIN table not allow to delete once its linked 
-- TWO OPTIONS of on delete - CASCADE --> will delete entire row records & SET NULL --> will delete the record but it set to null  

CREATE DATABASE emp_ON_DELETE;
USE emp_ON_DELETE;
DROP DATABASE  emp_on_delete;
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
ON DELETE CASCADE 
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

-- To Show INDEXES
SHOW INDEX FROM emp_main;

SELECT * FROM emp_main;
SELECT * FROM emp_br;

-- ON DELETE -- SET NULL CONSTRAINTS 
DELETE FROM emp_main     -- NOT RECOMMANDED to showcase SET NULL on Main Table. First need to delete branch table then main table, look below query for other br id's.
WHERE br_id = 2;         -- This will only delete records from MAIN table but not in Branch table

DELETE FROM emp_br  -- Works first delete branch table so it will shows deleted branch records as NULL
WHERE br_id = 3;

-- ON DELETE -- CASCADE
DELETE FROM emp_br  -- DELETE Branch record where id = 1 in BOTH TABLES 
WHERE br_id=1;

