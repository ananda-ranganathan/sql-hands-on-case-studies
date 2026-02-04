-- ==========================================================
-- File:        SQL_8.1_Constraints.sql
-- Topic:       Constraints
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Apply NOT NULL, UNIQUE, CHECK, and DEFAULT
--              constraints for data integrity.
-- ==========================================================

/*
CONSTRAINTS --> To resists user to input value while creating table and inserting Values (INSERT INTO)
PRIMARY KEY --> also known as UNIQUE and must used in atleast one of the table 
AUTO INCREMENT --> Eg., for roll numbers or emp id , need NOT to specify 1, 2, 3 .. while INSERT INTO VALUE of numbers as its automatically incremented by 1
NOT NULL --> need to enter some char/int is must, blank or empty spaces not allowed during INSERT INTO VALUES
DEFAULT --> this is user specified STRING that can allow as default value (to avoid default NULL if value not provided..if there is no data entered in INSERT INTO 
CHECK --> this is passed through CONDITION where to check salary ranges which allows user to input only above or equal or below ranges 
UNIQUE --> NO DUPLICATES 


*/
CREATE SCHEMA emp_const;
USE emp_const;
DROP TABLE emp_const;

-- TABLE CREATED WITH CONSTAINSTS

CREATE TABLE emp_const (
emp_ID INT PRIMARY KEY AUTO_INCREMENT , -- Error Code: 1062. Duplicate entry '1' for key 'emp_fn.PRIMARY'
emp_FN VARCHAR(30) NOT NULL, -- Error Code: 1048. Column 'emp_FN' cannot be null
emp_LN VARCHAR(30),
emp_GENDER VARCHAR(2) , CHECK (emp_GENDER IN ('M','F','0')), -- Error Code: 1406. Data too long for column 'emp_GENDER' at row 1 if not followed
emp_EOY DATE,          -- Error Code: 1292. Incorrect date value: '20-10-2021' for column 'emp_EOY' at row 1
emp_SKILL VARCHAR(30) DEFAULT 'Unassigned',
emp_Notice_Period VARCHAR(30),
emp_EXP_Salary INT, CHECK (emp_EXP_Salary > 30000) , -- Error Code: 3819. Check constraint 'emp_const_chk_2' is violated.
emp_Contact_No VARCHAR(12),
emp_Pincode INT UNIQUE,
emp_PAN VARCHAR (10) UNIQUE
) AUTO_INCREMENT= 100 ; -- this is contiune of emp id auto increment MEthod 1 and method 2  we can do after table crealtion i.e., during ALTER TABLE 

INSERT INTO emp_const  VALUES (1001,"RAJA","Rani","F","2023-12-30",NULL,"90 days 3 month",60000,"917636784",63876,"HUSGSKK"); 

DROP TABLE emp_const; 
SELECT * FROM emp_const;

-- CONSTAINTS VALIDATIONS
INSERT INTO emp_const VALUES (1,"Arun","Karthick","Male","20-10-2021","","30 days 1 month",10000,"9156688284",638004,"IDBYSXA"); -- check constaint on GENDER
INSERT INTO emp_const VALUES (1,"Arun","Karthick","Male","20-10-2021","","30 days 1 month",10000,"9156688284",638004,"IDBYSXA"); -- common issue in data format 
INSERT INTO emp_const VALUES (1,"Arun","Karthick","M","2021-10-28","","30 days 1 month",10000,"9156688284",638004,"IDBYSXA"); -- Check constaints on Salary as provided less than the condition
INSERT INTO emp_const VALUES (1,"","Karthick","M","2021-10-28","","30 days 1 month",50000,"9156688284",638004,"IDBYSXA"); -- No error with blank string colon on first name as constaint to not null FN & Default
INSERT INTO emp_const VALUES (100,NULL,"Rani","F","2023-12-30","Automation","90 days 3 month",60000,"917636784",63876,"HUSGSKK"); -- NULL value on First Name as constrainst to NOT NULL
INSERT INTO emp_const 
(emp_ID, emp_FN, emp_LN, emp_GENDER, emp_EOY,emp_Notice_Period, emp_EXP_Salary, emp_Contact_No,emp_Pincode, emp_PAN )
VALUES (1022, 'RAJA', 'Rani', 'F', '2023-12-30','90 days 3 month', 60000, '917636784', 62876, 'HU3GSKK'); -- Dont specify the coloum header [emp skill] in INSERT INTO and Values should be not given, if enter it wont log default entries


CREATE DATABASE EMPFN_Const;
USE EMPFN_CONST;
CREATE Table emp_FN(
empid INT PRIMARY KEY AUTO_INCREMENT,
empFN VARCHAR (30) NOT NULL
) AUTO_INCREMENT = 200;

CREATE TABLE emp_FN (
    empid INT PRIMARY KEY AUTO_INCREMENT,
    empFN VARCHAR(30) NOT NULL
) AUTO_INCREMENT = 200;

-- CONSTAINTS VALIDATIONS 
INSERT INTO emp_FN (empFN) VALUES ( "raja"),("RANI");  -- AUTO_INCREMENT constaraints
DROP TABLE emp_FN;
SELECT * FROM emp_fn;

-- ALTER/MODIFY/DROP Constraints for non added constaraints table 
-- TABLE WITHOUT CONSTARINTS
CREATE TABLE emp_const (
emp_ID INT PRIMARY KEY ,
emp_FN VARCHAR(30) ,
emp_GENDER VARCHAR(2) ,
emp_EOY DATE,
emp_SKILL VARCHAR(30) ,
emp_Notice_Period VARCHAR(30),
emp_EXP_Salary BIGINT,
emp_Contact_No VARCHAR(12),
emp_Pincode VARCHAR(6),
emp_PAN VARCHAR (10)
);
USE emp_const;
DROP TABLE emp_const;

-- ALTER --> ADD Constraints --> NOT NULL
ALTER TABLE emp_const 
MODIFY emp_FN VARCHAR(30) NOT NULL;

INSERT INTO emp_const (emp_ID, emp_FN, emp_GENDER, emp_EOY, emp_SKILL, emp_Notice_Period, emp_EXP_Salary, emp_Contact_No, emp_Pincode, emp_PAN) 
values (1021, NULL, 'F', '2023-12-30',"Automation",'90 days 3 month', 60000, '917636784', 62876, 'HU3GSKK');  -- Error Code: 1048. Column 'emp_FN' cannot be null

-- DROP NOT NULL
ALTER TABLE emp_const
MODIFY emp_FN VARCHAR(30);

-- ALTER --> ADD Constraints --> DEFUALT
ALTER TABLE emp_const
ALTER emp_SKILL SET DEFAULT  "UNASSIGNED";

INSERT INTO emp_const (emp_ID, emp_FN, emp_GENDER, emp_EOY, emp_Notice_Period, emp_EXP_Salary, emp_Contact_No, emp_Pincode, emp_PAN) 
values (1421, NULL, 'F', '2023-12-30','90 days 3 month', 60000, '917636784', 62876, 'HU3GSKK');  

-- DROP dafault comstaints
ALTER TABLE emp_const
ALTER emp_skill DROP DEFAULT;

-- ALTER --> ADD CHECK constraint --> Always provide alias name for the check constraints  
ALTER TABLE emp_const
-- ADD CHECK (emp_EXP_Salary >500000),
ADD CONSTRAINT chk_gender CHECK (emp_GENDER IN ('M','F','0'));

INSERT INTO emp_const (emp_ID, emp_FN, emp_GENDER, emp_EOY, emp_SKILL, emp_Notice_Period, emp_EXP_Salary, emp_Contact_No, emp_Pincode, emp_PAN) 
values (9, "Sindu", 'Female', '2023-12-30',"Testing",'90 days 3 month', 20, '917636784', 62876, 'HU3GSKK'); 
-- Error Code: 3819. Check constraint 'emp_const_chk_1' is violated.{for salary}
-- Error Code: 1406. Data too long for column 'emp_GENDER' at row 1 {for Gender}
-- DROP check constaints 
ALTER TABLE emp_const
DROP CHECK chk_gender;



Select * FROM emp_const;


