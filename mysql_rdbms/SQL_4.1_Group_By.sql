-- ==========================================================
-- File:        SQL_4.1_Group_By.sql
-- Topic:       GROUP BY Aggregation
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Demonstrate grouping and aggregation for
--              business reporting and analytics.
-- ==========================================================

USE employee;
SELECT * FROM employee; 
-- GROUP BY --> Column aggregation - Take the column name in which user need to Group. 
-- When using GROUP BY use any of aggregate function to find count, avg etc., is meaningful 

-- To find the AVG salary with group by(Each emp_jobdesc_role)


SELECT  emp_jobdesc, AVG(salary) -- AVG(Salary is Aggregate func and emp_jobdesc is non aggregate function)
FROM employee
GROUP BY emp_jobdesc; -- Why emp_jobdesc becuase groupby easily applied for NON-Aggregated Function 

-- find COUNT of how many manager in the table using group by
SELECT 
    emp_jobdesc, COUNT(empid)
FROM
    employee
GROUP BY emp_jobdesc;