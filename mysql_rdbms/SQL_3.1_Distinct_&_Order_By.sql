-- ==========================================================
-- File:        SQL_3.1_Distinct_&_Order_By.sql
-- Topic:       DISTINCT and ORDER BY
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Learn deduplication and sorting techniques
--              for structured query results.
-- ==========================================================

USE employee; 
SELECT * FROM employee;
-- DISTINCT is also know as UNIQUE which display only unique records (used to fectch non repeatable data)
SELECT emp_jobDesc FROM employee; -- shows all emp_job 
SELECT DISTINCT emp_jobdesc FROM employee; -- shows only unique details

-- ORDER BY --> kind of sorting, ascending (default output), descending 
-- (NOTE : USE ORDER BY sorting feature at the end-- if where condition used, first it get filter the whole table using WHERE condition 
-- and then sorting ORDER BY is allowed)
SELECT * FROM employee
ORDER BY emp_jobdesc; -- default by ascending order 
SELECT * FROM employee
ORDER BY emp_jobdesc DESC; -- sorted by decending order
SELECT * FROM employee
WHERE emp_jobdesc ="MANAGER"
ORDER BY SALARY; -- Combination with using WHERE and sorted by salary 

-- ORDER BY --> Custom Sorting using Switch Case
SELECT * FROM employee
ORDER BY ( CASE emp_jobdesc
WHEN "MANAGER" THEN 1           -- WHEN priority is entered THEN set it to first place 
WHEN "CEO" THEN 2               -- After manager priority is in first place next CEO is set to second place
WHEN "Admin" THEN 199   -- here for sake, in third place it get order by set to Admin only..here noticed the numbering is not matter when not above than ELSE
WHEN "HR" THEN 200              -- ORDER BY forth place as numbering in ascending order before else condition
ELSE 500                        -- after we set all switch cases by priorty order by using ELSE condition for rest of jobdesc is orderby randomly 
END                             -- Ending the SWITCH Statement
);

SELECT * FROM employee
ORDER BY ( CASE emp_jobdesc
WHEN "MANAGER" THEN 1           -- WHEN priority is entered THEN set it to first place 
WHEN "CEO" THEN 2               -- After manager priority is in first place next CEO is set to second place
WHEN "Admin" THEN 199   -- here for sake, in third place it get order by set to Admin only..here noticed the numbering is not matter when not above than ELSE
WHEN "HR" THEN 200              -- ORDER BY forth place as numbering in ascending order before else condition
ELSE 500                        -- after we set all switch cases by priorty order by using ELSE condition for rest of jobdesc is orderby randomly 
END                             -- Ending the SWITCH Statement
),emp_name;         -- Combination --> ORDER BY with name A to Z based on job desc 
