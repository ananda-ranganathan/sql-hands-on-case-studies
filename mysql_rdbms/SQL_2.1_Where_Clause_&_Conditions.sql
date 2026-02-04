-- ==========================================================
-- File:        SQL_2.1_Where_Clause_&_Conditions.sql
-- Topic:       WHERE Clause and Conditions
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Apply conditional filtering to queries using
--              operators, ranges, and logical expressions.
-- ==========================================================

-- Where clause (Used to filter records) and conditions  
create schema Employee;
use Employee;
create table Employee(
empid INT primary key
);
desc table employee;
Alter table employee add column emp_name varchar(30 ), add column emp_jobDesc Varchar(30), add column salary varchar(10);

select * from employee;
insert into employee values (1,"RAM","ADMIN",1000000),(2,"Harini","Manager",2500000),(3,"George","Sales",2000000),(4,"Ramya","Sales",1300000),
(5,"Meena","HR",2000000),(6,"Ashok","Manager",3000000),(7,"Abdul","HR",2000000),(8,"Ramya","Engineer",1000000),(9,"Raghu","CEO",8000000),
(10,"Aravind","Manager",2800000),(11,"Akshay","Engineer",1000000),(12,"John","Admin",2200000);
insert into employee (empid,emp_name,emp_jobDesc) values (13,"abinya","Fake")
/*
where clause queries (Equal =,Lessthan <,Greater than >,Less than or equal <=, Greater than or equal >=, Not Equal <> or !=, 
The WHERE clause can be combined with AND, OR, and NOT operators.
The AND and OR operators are used to filter records based on more than one condition:
The AND operator displays a record if all the conditions separated by AND are TRUE.
The OR operator displays a record if any of the conditions separated by OR is TRUE.
The NOT operator displays a record if the condition(s) is NOT TRUE.
between certain range [BETWEEN], TO search a pattern using WILDCARDS %,_  [LIKE], To specify multiple possible values for a column [IN],
Limited records need to be displayed [LIMIT] ) */
 
SELECT * from employee 
WHERE emp_name = "Ramya"; -- select * from table_name where column_name condition_Operator [=] (here used equal to operator) given values "" ;
SELECT * FROM employee
WHERE emp_name != "Ramya"; -- select * from table_name where column_name condition_Operator [<>],[!=] (here used NOT EQUAL to operator) given values "" ;
SELECT * FROM employee
WHERE salary > 2000000 AND emp_jobDesc != "Manager" ; -- select * from table_name where column_name condition_Operator [>](here used Greater than operator) 
-- AND another coloumn name [!=] (here used not equal to operator)  given values "" ; (AND operator combined with condition operator)
SELECT * FROM employee
WHERE emp_jobDesc = "HR" AND emp_jobDesc = "HR"; -- emp_jobDesc = HR - Condition is True for AND --> display output
SELECT * FROM employee
WHERE emp_jobDesc = "HR" AND emp_jobDesc = "Sales"; -- emp_jobDesc = HR , sales Condition is NOT TRUE for AND --> NO output
-- Ques - display details only HR , Sales from job desc??
SELECT * FROM employee
WHERE emp_jobDesc = "HR" OR emp_jobDesc = "Sales"; -- METHOD 1 --> OR displays records if any of the condition is True
SELECT * FROM employee
WHERE emp_jobDesc IN ("HR","Sales"); -- Method 2 is more appropriate --> Using IN is like LIST we can add more sperated by ("",""); 
SELECT * FROM employee
WHERE salary BETWEEN 2000000 AND "2500000"; -- To fetch record ranges from to uses Between (always suffix AND)
SELECT * FROM employee
WHERE emp_name IN ("HARINI","George","MEENA","John") AND salary BETWEEN 2000000 AND 25000000 OR empid =10 ; -- there is no limit to use AND OR operator 
-- [IN --> records pulled from name, AND , BETWEEn --> salary between records range from to salary digits, OR --> any one condition true empid =10 but in between range 28k]
SELECT * FROM employee
LIMIT 4 ;  -- Limited records displayed as per condtion 4/13 records
 
-- LIKE used for partern filter., for eg. fetch details starting with alpha A or pull records that contain middle letter A or pull records that end with letter A 
-- or anywhere A letter present in string or Starting and ending wth same letter A Note: even numbers we can filter using wildcards
-- WILDCARDS % (percentage) [Displays Zero or More Character] , _ (underscore), / (escape sequence)
SELECT * FROM employee
WHERE emp_name LIKE '%R'; -- NO Records displayed as in Table there is NO LETTER ENDs with %R (the list does not end with lAST letter R)
SELECT * FROM employee
WHERE emp_name LIKE '%R%'; -- Records displayed as in Table as LETTER R presented in MIDDLE %R%
SELECT * FROM employee
WHERE emp_name LIKE 'R%'; -- Pulls records only contain all the name list starting with LETTER R [R%]
SELECT * FROM employee
WHERE emp_name LIKE 'A%A'; -- A contains before and after % which means only starting and ending letter should be mentioned leter A
SELECT * FROM employee
WHERE emp_name LIKE 'A%A%'; -- Starting , ending name should be letter A also displays inbtween A 
-- ques need starting salary digit is 3 using & wildcard??
SELECT * FROM employee
WHERE salary LIKE '3%';
-- LIKE wildcard _ to fetch placeholder anywhere
SELECT * FROM employee
WHERE emp_jobDesc LIKE '___a%'; -- skipped first 3 letters as three underscore symbol have been used then fetched letter A teriminated by %

UPDATE employee
SET salary = 45600099
WHERE salary = "NULL"; -- NOT WORKING for Default assigned null values need to search solution

UPDATE employee 
SET emp_jobDesc ="DOCTOR"
WHERE emp_jobDesc = "Engineer"; -- updated value enginner to doctor

DELETE FROM employee
WHERE empid = 11; -- deleted 11 th row, also we can able to delete anything 

--