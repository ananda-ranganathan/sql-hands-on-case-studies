-- ==========================================================
-- File:        SQL_5.1_Functions.sql
-- Topic:       SQL Functions
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Explore built-in functions for string,
--              numeric, and aggregate operations.
-- ==========================================================

-- https://www.techonthenet.com/mysql/functions/index.php 
-- FUNCTION - Perform a Specific Task (eg., in Salary Column --> fetch Minimum Salary, Maximum Salary, Overall Count and Perform Calculation)
-- AGGREGATE FUNCTIONS --> COUNT, MIN, MAX, AVG, SUM (Doing operation with Group of values )
USE employee;
SELECT * FROM employee;
 
-- COUNT FUNCTION
SELECT COUNT(*)     -- Total Count of employee is 12 ROWS [ NOTE: SPACE NOT ALLOWED COUNT and BRACKET (*) i.e., COUNT(*) 
FROM employee;
SELECT COUNT(*) Total_Employee     -- Provide column header rename as per end user; check output header name
FROM employee;
SELECT COUNT(*) TOTAL_NO_OF_MANAGER  -- COUNT Combination with WHERE Condition
FROM employee
WHERE emp_jobdesc = "Manager";
-- To Find AVERAGE 
SELECT AVG(salary)              -- AVG is average ; instead star * use salary --> taking all salary from where condition manager 
FROM employee
WHERE emp_jobDesc = "MANAGER"; 
-- To Find SUM
SELECT SUM(salary)               -- To find sum of two numbers of same column using where condition 
FROM employee
WHERE emp_jobdesc = "SALES";
-- To Find MAX (Maximum) values
SELECT MAX(Salary)
FROM employee;
-- To Find MIN (Minimum) values
SELECT MIN(salary)
FROM employee;
-- To Find MOD
SELECT MOD(12,5);
SELECT 12 MOD (0.18);

-- STRING UPPERCASE
SELECT UCASE(emp_name) Name, salary -- Name is Alias given to header as per user
FROM employee;
-- STRING LOWERCASE
SELECT LCASE(emp_jobdesc) Job_Role, emp_name -- Combination of lowercase and orderby
FROM employee 
ORDER BY emp_name;
-- STRING LENGTH OF CHARACTER
SELECT emp_name,CHARACTER_LENGTH(emp_name) Char_count
FROM employee
ORDER BY char_count DESC;             -- Creaated Temporary alias coloumn name (Char_Count) to display in output as new column
-- STRING CONCATINATION (CONCAT)
SELECT emp_name, CONCAT("RS. ",salary) Salary_in_RS --  PREFIX (Add Prefix Before Original Word) FORMAT --> CONCAT(" ---- ", column name)
FROM employee
ORDER BY emp_name ASC; -- Order by AScending (ASC)

UPDATE employee
SET salary = 246989006
WHERE  emp_jobdesc = "CEO";

-- STRING FORMAT --> Seprate Digits By Comma
SELECT emp_name, CONCAT("RS. ",FORMAT(salary,0)) Salary_in_RS  -- Decalare by Zero 0 because there is no Deccimal value (0 return no decimal)
FROM employee;                                         -- Suppose if we need Decimal value --> for eg. 12.04 put FORMAT(salary,2))
-- STRING LEFT 
SELECT emp_jobdesc, LEFT(emp_jobdesc,4)  --  To Display only certain letters in String (starting from Left)
FROM employee;
-- STRING RIGHT
SELECT emp_jobdesc, RIGHT(emp_jobdesc,3)  --  To Display only certain letters in String (starting from RIGHT towards LEFT)
FROM employee;
-- STRING TRIM
SELECT salary ,emp_name , TRIM(emp_jobdesc)  -- USE to TRIM column strings (eg, ename, emp_jobdesc)
FROM employee;
