
-- ==========================================================
-- File:        SQL_1.2.1_Hands-On_Basic_Queries.sql
-- Topic:       Basic SELECT Queries
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Demonstrate simple SELECT statements with
--              filtering, projection, and ordering.
-- ==========================================================
/*
Topic 1 - DataTypes
Character Data Types 
CHAR [255bytes] (3)
VARCHAR [64kilobytes] (100)
TEXT [Used to store bigger files]
BLOB  - Binary Large Object File [used to store image in binary format]
uses of CHAR - Abbreviation like airport LLM 'ALB'

Numeric Data Type
INT
DECIMAL (5,2) - 999.99 WHERE LAST 2 is the precision of DIGIT that allow for decimal places

-- Single line comments

show character set;
-- Basic Queries
show databases;
 Basic Queries 
(Show,Create database,Drop,Use,create Table, describe table, drop table, alter table(add column),insert into (values),
insert into (secific column's values),select * from tablename,select column from tablename) 

*/

SHOW CHARACTER SET;
SHOW DATABASES;
CREATE DATABASE My_Details;
CREATE SCHEMA MY_Details;
DROP DATABASE MY_Details;
USE My_Details;

CREATE TABLE mydetails (
	ID INT PRIMARY KEY,
    name VARCHAR(30),
    Email_ID VARCHAR(80),
    Contact_No VARCHAR(12),
    address VARCHAR(100),
    pincode INT
);

DESCRIBE mydetails;
drop table mydetails;
Alter TABLE mydetails add column ID INT primary key ;
Alter Table mydetails add column Country Varchar (20);
Alter Table mydetails drop column country;
ALTER TABLE employee RENAME COLUMN hire_date TO YEAR_DATE; -- Change Column header name 
INSERT INTO mydetails VALUES (1,"Anand","anandharin@gmail.com","91599223344","20/1,Yamumanai street,Vcatram,erod",638002);

INSERT INTO mydetails VALUES (
2,"Balaji","Balaji@gmail.com",83648264238,"absehnagar",7837),(3,"gdueg","gjdgjgdaj@gmal.comn",894326794289,"googleno1,verst shrj",0987),
(4,"guru","guru@gmail.com",642837672,"gurunagar, no10,ar",67436),(5,"akil","akil@gmail.com",83648264238,"akil no 2, anbc ,illaam",927474),
(6,"dummyname","dummyemail@gmail.com","687687678","addressplease",97897);

INSERT into mydetails values (7,"dummyname","dummyemail@gmail.com","687687678","addressplease",97897);

INSERT INTO mydetails (ID,Email_ID) values (8,"eight@gmail.com");
select * from mydetails;
select ID,Name,pincode from mydetails;


-- To Find Duplicate records 
CREATE DATABASE Employee;
USE Employee;
CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50),
    email VARCHAR(100),
    department VARCHAR(50)
);

INSERT INTO employees (emp_id, emp_name, email, department) VALUES
(1, 'Asha',   'asha@gmail.com', 'HR'),
(2, 'Ravi',   'ravi@gmail.com', 'IT'),
(3, 'Asha',   'asha@gmail.com', 'HR'),   -- full duplicate
(4, 'John',   'john@gmail.com', 'Finance'),
(5, 'Ravi',   'ravi@gmail.com', 'IT'),   -- full duplicate
(6, 'Meena',  'meena@gmail.com','IT');

-- To Find Duplicate by Group + Having > 1 (Based on Email)
SELECT email, COUNT(*) AS cnt
FROM employees
GROUP BY email
HAVING COUNT(*) > 1; 

-- To Find Duplicate by Group + Having > 1 (Select * )
SELECT *
FROM employees
WHERE email IN (
    SELECT email
    FROM employees
    GROUP BY email
    HAVING COUNT(*) > 1
);

-- To Find Duplicate by Row Number (Window Function) (Based on Email) (Result -- only duplicates, original removed)

SELECT * FROM (
    SELECT *,
		ROW_NUMBER() OVER (PARTITION BY email ORDER BY emp_id ) AS winfun
    FROM employees
) AS temp
WHERE winfun > 1;




