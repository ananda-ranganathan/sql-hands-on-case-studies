-- ==========================================================
-- File:        SQL_7.1_Joins.sql
-- Topic:       SQL Joins
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Demonstrate INNER, LEFT, RIGHT, FULL joins
--              with real-world datasets.
-- ==========================================================

/* JOINs
-- To Combine multiple Reference table 
-- Types of Join 
[JOIN or {INNER} --> It will avoid NULL VALUES, means it will works as exact match 
 LEFT -- WILL lookinto first and fore most table..mostly concentrate on MAIN table ...will display all records including NULL values of LEFT TABLE 
 RIGHT 
 OUTER
 FULL
 UNION 

*/

CREATE DATABASE emp_joins;
USE emp_joins;

-- Referencing table 1
CREATE TABLE emp_br1 (
    br1_emp_pin INT PRIMARY KEY AUTO_INCREMENT,
    br1_emp_loc VARCHAR(20) UNIQUE,
    br1_emp_addr VARCHAR(20) NOT NULL
)  AUTO_INCREMENT=1100;
SELECT * FROM emp_br1;
DROP TABLE emp_br1;
SHOW INDEX FROM emp_br1;
-- Inserting Column values for reference table 1
INSERT INTO emp_br1 ( br1_emp_loc, br1_emp_addr) VALUES ("INDIA","220 Street"),
														("AUSTRALIA","QUEEN Street") ;
INSERT INTO emp_br1 ( br1_emp_loc, br1_emp_addr) VALUES	("SOUTH ASIA","sount street");
INSERT INTO emp_br1 ( br1_emp_loc, br1_emp_addr) VALUES	("SOUTH AMERICA","America street");
INSERT INTO emp_br1 ( br1_emp_loc, br1_emp_addr) VALUES	("SOUTH austrailia","sount sudan");
INSERT INTO emp_br1 ( br1_emp_loc, br1_emp_addr) VALUES	("NORTH austrailia","sount sudan"),
														("NORTH INDIA","north street"),
                                                        ("AMERICA","southern 2347 street"),
                                                        ("AFRICA","20/1 yamunai street"),
                                                        ("SOUTHERN INDIA","Veerapan Chat"),
                                                        ("WEST COAST INDIA","Raja Steret"),
                                                        ("AUSTRIA","SUTRAIA 2678 "),
                                                        ("HUNGARY","elumahu area"),
                                                        ("ANTRATICA","Ice velinh"),
                                                        ("ICE LAND","SNOW AREA"),
                                                        ("WEST COSTAL","Costal Area"),
                                                        ("EAST COASTAL","VERMA loc"),
                                                        ("Northern COASTAL","North side area"),
                                                        ("KOREA","KOREAN STREET"),
                                                        ("WESTERN GHATS","WEST ghats")
                                                        ;
-- Referencing table 2
CREATE TABLE emp_br2 (
br2_emp_branch_id INT PRIMARY KEY ,
br2_emp_DOB YEAR ,
br2_emp_YOE FLOAT , CHECK (br2_emp_YOE > 2.5 ) ,
emp_EXP_Salary INT, CHECK (emp_EXP_Salary > 30000) 
);
SELECT * FROM emp_br2;
-- Inserting Column values to reference table 2 
INSERT INTO emp_br2 VALUES  (1,'1993',3,32000);
INSERT INTO emp_br2 VALUES (2,'1995',3.5,75000),(3,'1978',5.5,50000),
(4,'2020',7,38000),(5,'1990',9.0,45000),(6,'1999',4,67000),(7,'1963',8,42000),(8,'1999',7.5,96000),(9,'2021',3.5,112000),(10,'2021',9.9,110000),(11,'2023',5.7,122000),(12,'2024',11.5,1900000),
(13,'1909',3.3,32000),(14,'2024',6.5,55000),(15,'1990',6,134000),(16,'1997',3,32000),(17,'2025',12.5,380000),(18,'1990',4.5,100000),(19,'2020',9.5,132000),(20,'2023',10,322000);

-- MAIN TABLE 1
CREATE TABLE emp_main (
emp_id INT PRIMARY KEY AUTO_INCREMENT  ,
emp_name VARCHAR(30) NOT NULL,
emp_gender CHAR(1) ,
	CONSTRAINT emp_gen CHECK ( emp_gender IN ('M','F','0') ) ,
emp_job_desc VARCHAR (20) DEFAULT "Unassigned"  ,
br1_emp_pin INT , -- LInking refence table 1 
CONSTRAINT br1_ref FOREIGN KEY ( br1_emp_pin ) REFERENCES emp_br1 (br1_emp_pin) 
	ON DELETE SET NULL , 
br2_emp_branch_id INT , -- Linking Reference table 2
CONSTRAINT br2_ref FOREIGN KEY (br2_emp_branch_id) REFERENCES emp_br2 (br2_emp_branch_id)
	ON DELETE CASCADE 
) AUTO_INCREMENT =1 ;
DROP TABLE emp_main;
-- Inserting column values to main table 
INSERT INTO emp_main (emp_name,emp_gender, emp_job_desc, br1_emp_pin, br2_emp_branch_id) 
VALUES 
("Ramya",'F',"AUTOMATION",1101,1),
("Ram",'M',"TESTING",1100,1),
("ARUN",'M',"ENGINEER",1106,6),
("Anand",'M',"Data ~ Scientist",1106,6),
("Ranga",'M',"Data Analyst",1107,7),
("RAMU",'M',"Developer",1119,20),
("Sindhu",'F',"Fashion",1115,15),
("Giraya",'F',"Designer",1116,16),
("GINA",'F',"E-COM",1109,10),
("George",'M',"AUTOMATION",1118,18),
("Sabari",'M',"Tester",1114,1),
("MAINA",'F',"Engineer",1107,7),
("Badri",'M',"Service Eng",1106,6),
("Cathy",'F',"Client",1109,9),
("Velu",'M',"Developer",1110,10),
("Emilia",'F',"Manager",1101,1),
("Xilonen",'F',"Cheetha",1113,13),
("Nevulite",'M',"Dragon",1109,9),
("IFA",'M',"",1114,14),
("Furina",'F',"LADY",NULL,NULL),
("NAVIA",'F',"Claymore",1115,NULL),
("Kinich",'M',"AUTOMATION",1111,NULL),
("Kinich",'M',"AUTOMATION",NULL,NULL),
("Venti",'M',"Croud",NULL,NULL) ;

SELECT * FROM emp_br1;
SELECT * FROM emp_br2;
SELECT * FROM emp_main;
-- 

-- JOIN or INNER JOIN
SELECT emp_id, emp_gender, emp_job_desc, br1_emp_loc
FROM emp_main
INNER JOIN emp_br1 
ON emp_main.br1_emp_pin = emp_br1.br1_emp_pin -- Inner join condition which do the records with PEFECT match. means it WON'T display NULL records
ORDER BY emp_id;

-- LEFT JOIN
SELECT emp_main.emp_id,emp_main.emp_gender,emp_main.emp_job_desc, emp_br1.br1_emp_loc
FROM emp_main
LEFT JOIN emp_br1 -- WILL lookinto first and fore most table..mostly concentrate on MAIN table (FROM emp_main)
ON emp_main.br1_emp_pin = emp_br1.br1_emp_pin -- will display first the perfect match records of wriiten conditon, including NULL/all records of LEFT TABLE(emp_main)
ORDER BY emp_id;

-- RIGHT JOIN
SELECT emp_main.emp_id,emp_main.emp_gender,emp_main.emp_job_desc, emp_main.br1_emp_pin, emp_br1.br1_emp_loc
FROM emp_main
RIGHT JOIN emp_br1 -- WILL lookinto Right Most table (emp_br1)
ON emp_main.br1_emp_pin = emp_br1.br1_emp_pin -- will display first the perfect match records of wriiten conditon, including NULL/all records of RIGHT TABLE(emp_br1)
ORDER BY emp_id;

-- NULL Value Validations
SELECT * FROM emp_br1
WHERE br1_emp_loc IN ("AFRICA","ANTRATICA","EAST COASTAL","KOREA","Northern COASTAL","SOUTH ASIA","WEST COSTAL");
SELECT  br1_emp_pin FROM emp_main
WHERE br1_emp_pin  IS NULL ;

-- JOIN Alias name for Tables AS
SELECT em.emp_id, em.emp_gender, em.emp_job_desc, br1.br1_emp_loc
FROM emp_main AS em
JOIN emp_br1 AS br1
ON em.br1_emp_pin = br1.br1_emp_pin ; -- Join condition which do the records with PEFECT match. means it WON'T display NULL records. And it wont maintain Order By Sorting in outputs

-- USING WHERE to JOIN Multiple Tables
SELECT emp_id,br1.br1_emp_pin, em.emp_gender, em.emp_job_desc, br1.br1_emp_loc, br1.br1_emp_addr, br2.emp_EXP_Salary
FROM emp_main AS em ,emp_br1 AS br1, emp_br2 AS br2
WHERE em.br1_emp_pin = br1.br1_emp_pin = em.br2_emp_branch_id = br2.br2_emp_branch_id  -- give condition equal to instead of AND
ORDER BY emp_id;

-- USING multiple JOIN
SELECT 
	em.emp_id,
    br1.br1_emp_pin,
    em.emp_gender,
    em.emp_job_desc,
    br1.br1_emp_loc,
    br1.br1_emp_addr,
    br2.emp_EXP_Salary
FROM emp_main AS em
CROSS JOIN emp_br1 AS br1 ON em.br1_emp_pin = br1.br1_emp_pin 
LEFT JOIN emp_br2 AS br2 ON em.br2_emp_branch_id = br2.br2_emp_branch_id
ORDER BY em.emp_id;


SELECT * FROM emp_br1;
SELECT * FROM emp_br2;
SELECT * FROM emp_main;
--  Count of each employee by name in each job desc with help of emp id 
SELECT br2.br2_emp_DOB, COUNT(br2.br2_emp_DOB) AS Total_Count,
GROUP_CONCAT( em.emp_name ORDER BY em.emp_name SEPARATOR ', ' ) AS emp_Names,  -- LEARNED Group_CONCAT( SEPERATOR ', ' )
GROUP_CONCAT( em.emp_job_desc SEPARATOR ', ' ) AS emp_Job_Skill
FROM emp_main AS em
JOIN emp_br2 AS br2 
ON br2.br2_emp_branch_id = em.br2_emp_branch_id 
GROUP BY br2.br2_emp_DOB
ORDER BY total_count DESC;

-- UNION 
-- create client table similar to branch table
CREATE TABLE clients (
client_id INT PRIMARY KEY AUTO_INCREMENT,
location VARCHAR(30) NOT NULL,
addr VARCHAR(200) );

CREATE TABLE BRANCH (
Branch_id INT PRIMARY KEY AUTO_INCREMENT,
location VARCHAR(30) NOT NULL,
addr VARCHAR(200) );

INSERT INTO clientS VALUES(11,"XYX","10th Block");
INSERT INTO clientS VALUES(21,"Ce","120  Block");
INSERT INTO clientS VALUES(32,"SSS","21 ABC ");

-- combines the two tables removing duplicates
SELECT * FROM branch 
UNION 
SELECT * FROM clients;

-- combines the two tables without removing duplicates
SELECT * FROM branch
UNION ALL
SELECT * FROM clients;


--
