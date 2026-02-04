-- ==========================================================
-- File:        SQL_11.1_Sub_Queries_Exists_Any_All.sql
-- Topic:       Subqueries and EXISTS/ANY/ALL
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Use subqueries for filtering and advanced
--              query logic.
-- ==========================================================

/* 
-- A subquery is a query nested inside another query. It is used to retrieve data that will be used by the main query, often to filter, compare, or calculate values.
-- The Subqueries (inner) always run first, and their result is passed to the main (outer) query.
   -- 
*/
CREATE DATABASE SUB_EMP;
USE SUB_EMP;

-- Reference Table 1
CREATE TABLE br_emps (
br_id INT PRIMARY KEY AUTO_INCREMENT,
br_name VARCHAR(30) NOT NULL,
br_addr VARCHAR(200) );

-- Main Table 1
CREATE TABLE main_emps (
emp_id INT PRIMARY KEY AUTO_INCREMENT,
emp_name VARCHAR(30) NOT NULL,
emp_job_desc VARCHAR(20),
emp_salary BIGINT,
br_id INT,
CONSTRAINT FK_bref FOREIGN KEY main_emps(br_id) REFERENCES br_emps(br_id)
ON DELETE SET NULL);

INSERT INTO br_emps VALUES(1,"Chennai","16 ABC Road");
INSERT INTO br_emps VALUES(2,"Coimbatore","120 15th Block");
INSERT INTO br_emps VALUES(3,"Mumbai","25 XYZ Road");
INSERT INTO br_emps VALUES(4,"Hydrabad","32 10th Street");

INSERT INTO main_emps VALUES(1,'Ram','ADMIN',1000000,2);
INSERT INTO main_emps VALUES(2,'Harini','MANAGER',2500000,2);
INSERT INTO main_emps VALUES(3,'George','SALES',2000000,1);
INSERT INTO main_emps VALUES(4,'Ramya','SALES',1300000,2);
INSERT INTO main_emps VALUES(5,'Meena','HR',2000000,3);
INSERT INTO main_emps VALUES(6,'Ashok','MANAGER',3000000,1);
INSERT INTO main_emps VALUES(7,'Abdul','HR',2000000,1);
INSERT INTO main_emps VALUES(8,'Ramya','ENGINEER',1000000,2);
INSERT INTO main_emps VALUES(9,'Raghu','CEO',8000000,3);
INSERT INTO main_emps VALUES(10,'Arvind','MANAGER',2800000,3);
INSERT INTO main_emps VALUES(11,'Akshay','ENGINEER',1000000,1);
INSERT INTO main_emps VALUES(12,'John','ADMIN',2200000,1);
INSERT INTO main_emps VALUES(13,'Abinaya','ENGINEER',2100000,2);
INSERT INTO main_emps VALUES(14,'Vidya','ADMIN',2200000,NULL);
INSERT INTO main_emps VALUES(15,'Ranjani','ENGINEER',2100000,NULL);

SELECT * FROM main_emps;
SELECT * FROM br_emps;

-- Subqueries to find oerall emp AVG salary
SELECT emp_name, emp_salary 
FROM main_emps
WHERE emp_salary > (SELECT AVG(emp_salary) FROM main_emps);

SELECT AVG(emp_salary) FROM main_emps;

-- Sub query to find employee name in particulaar branch location
SELECT * FROM main_emps
WHERE br_id  = (SELECT br_id FROM br_emps AS br
WHERE br_name = "chennai");

-- Sub query to find Minimum salary 
SELECT * FROM main_emps
WHERE emp_salary = (SELECT MIN(emp_salary) FROM main_emps);

-- Sub query to find Minimum salary also by name and location chennai
SELECT * FROM main_emps
WHERE emp_salary = (SELECT  MIN(emp_salary) FROM main_emps 
JOIN br_emps ON main_emps.br_id = br_emps.br_id

WHERE br_name = "chennai");

--
--