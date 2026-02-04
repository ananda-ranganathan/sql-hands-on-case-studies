-- ==========================================================
-- File:        SQL_5.2.1_Date_&_Time_Function.sql
-- Topic:       Date and Time Functions
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Work with date/time manipulation for
--              scheduling and reporting use cases.
-- ==========================================================

USE employee;  
SELECT * FROM employee;
ALTER TABLE employee ADD COLUMN hire_date DATE; -- here DATE is one of datatype
UPDATE employee
SET hire_date ="1993-10-10"; -- DATE formate YYYY-MM-DD 
UPDATE employee
SET hire_date ="1995-07-10"
WHERE emp_jobdesc IN ("CEO");
ALTER TABLE employee RENAME COLUMN hire_date TO YEAR_DATE; -- Change Column header name 
ALTER TABLE employee ADD COLUMN yyyy YEAR; 

UPDATE employee
SET yyyy ="23"                     -- YEAR is datatype can take last 2 digit of year 24 or YYYY 2024
WHERE emp_jobdesc IN ("MANAGER");
ALTER TABLE employee ADD COLUMN sys_time TIMESTAMP;
UPDATE employee
SET sys_time = CURRENT_TIMESTAMP; -- Capture sys time when it run and it wont get updated to real time

SELECT NOW(); -- NOW or TIMESTAMP is same. NOW is one of date/time function which displays current date and time and also used to update query to update timestamp
SELECT DATE(NOW()); -- DATE(NOW()) or CURDATE() Display only DATE part
SELECT DATE_FORMAT(CURDATE(),"%M/%D/%Y"); -- To change the date format [Capital M - returns months in word (MAY), CAPTIAL D - returns 13th, capital Y returns YYYY (2025)]
SELECT DATE_FORMAT(CURDATE(),"%m/%d/%y"); -- To change the date format [small m - returns months in number (05) , small d - returns 13 , small y returns YY (25)]   
SELECT DATE_FORMAT(CURDATE(),"%m-%d.%y") AS DATE; -- ("AS" Alias keyword is optional with or without it works), we can use any symbol hypen,slash,dot betwwen date
SELECT DATEDIFF(CURDATE(),"2021/02/03") AS DAYS; -- Calculating Days from given Date
SELECT ADDDATE(CURDATE(),INTERVAL 1 DAY) AS TOMARROW; -- fetching tomarrow date Note: in interval we can give any number or even months or year or week
