-- ==========================================================
-- File:        SQL_6.1_Foreign_Key.sql
-- Topic:       Foreign Keys
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Define and enforce relational integrity
--              between tables using foreign keys.
-- ==========================================================

-- Foreign Key is used to connect multiple tables with main Primary Key Table 
-- Example, table 1 & Table 2 have unique Primary Key, but in order to connect with one table, in Table 1 --> act as primary key and table 2 ROW ID prinmary key is Stored as foreign key in table 1
-- There can be multiple foreign key in one table 
-- ALWAYS CREATE Forign KEY FIRST then MAIN TABLE because we need to first know about the branches inside the main table 
-- Error Code: 3730. Cannot drop table 'emp_br' referenced by a foreign key constraint 'emp_branch_id' on table 'emp_main'.  
-- Once foreign key and table linked to mian table, we cant able to delete foreign table, but we can frop main table followed by branch foreign table
-- the above dependency will be handled by ON-DELETE keyword 
-- Foreign Key Table 1 --> Emp Branch info

CREATE TABLE emp_br (
	emp_br_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_br_name VARCHAR (30) NOT NULL,
	emp_br_addr VARCHAR (200)
);

SELECT * FROM emp_br;

DROP TABLE emp_br;  -- Error Code: 3730. Cannot drop table 'emp_br' referenced by a foreign key constraint 'emp_branch_id' on table 'emp_main'.

-- Primary Key Table 1               
CREATE TABLE emp_main (
	emp_ID INT PRIMARY KEY AUTO_INCREMENT,
	emp_FN VARCHAR(30) NOT NULL,
	emp_jobdesc VARCHAR(20),
	emp_salary BIGINT,
	emp_br_id INT,        -- Linking branch emp_br_id to main table
CONSTRAINT emp_branch_id FOREIGN KEY (emp_br_id) REFERENCES emp_br(emp_br_id)   /*  Implement Foreign key followed and foriegn key indicate by (emp_br_id from branch table ) 
												 followed by need to refer which table? here Branch table followed by column name (Branch table primary key) 
                                                 REFERENCE KEYWORD {Branch table name }{Branch Table its primary key column name} 
                                                 and also in front add CONSTRAINST Keyword to make alias name to refer/alter/drop foriegn key TABLES   */
);

ALTER TABLE emp_main
DROP FOREIGN KEY emp_branch_id;

ALTER TABLE emp_main
ADD FOREIGN KEY (emp_br_id) REFERENCES emp_br(emp_br_id);

DROP TABLE emp_main;

SELECT * FROM emp_main;

ALTER TABLE emp_main ADD COLUMN emp_job_desc VARCHAR (20);
 ALTER TABLE emp_main RENAME COLUMN emp_EXP_Salary to emp_Salary;
ALTER TABLE emp_main DROP COLUMN emp_SKILL;
ALTER TABLE emp_main 
MODIFY emp_ID INT AUTO_INCREMENT;
ALTER TABLE emp_main AUTO_INCREMENT =101;
ALTER TABLE emp_main
MODIFY emp_salary BIGINT AFTER emp_job_desc;


SELECT * FROM emp_main;

INSERT INTO emp_main 
(emp_FN, emp_jobdesc, emp_salary)
VALUES 
	("Ram","ADMIN","1000000"),
	("Harini","Manager","2500000"),
    ("George","SALES","2000000"),
	("Ramya","SALES","1300000"),
    ("Meena","HR","2000000"),
    ("Ashok","Manager","3000000"),
    ("Abdul","HR","2000000"),
    ("Ramya","ENGINEER","1000000"),
    ("Raghu","CEO","8500000"),
    ("Arvind","Manager","2700000"),
    ("Akshay","ENGINNER","1500000"),
    ("John","ADMIN","3500000"),
    ("Abinya","MHR","2900000");
    
SELECT * FROM emp_main;

INSERT INTO emp_br (emp_br_name, emp_br_addr) 
VALUES  ("chennai","10 street"),
		("blore","20th area"),
        ("delhi","25th road");

SELECT * FROM emp_br;
DROP TABLE emp_main;

/*
-- Foreign Key Table 1 --> Emp personal info
emp_GENDER VARCHAR(2),
emp_Contact_No VARCHAR(12),
emp_Pincode VARCHAR(6),
emp_PAN VARCHAR (10)

-- Foreign Key table 2 --> Emp porfessional info 
emp_SKILL VARCHAR(30),
emp_Notice_Period VARCHAR(30),
emp_EOY DATE,
*/




INSERT INTO emp_main 
(emp_FN, emp_jobdesc, emp_salary,emp_br_id)
VALUES 
	("Ram","ADMIN","1000000",101),
	("Harini","Manager","2500000",102),
    ("George","SALES","2000000",103),
	("Ramya","SALES","1300000",102),
    ("Meena","HR","2000000",102),
    ("Ashok","Manager","3000000",101),
    ("Abdul","HR","2000000",103),
    ("Ramya","ENGINEER","1000000",103),
    ("Raghu","CEO","8500000",102),
    ("Arvind","Manager","2700000",101),
    ("Akshay","ENGINNER","1500000",101),
    ("John","ADMIN","3500000",102),
    ("Abinya","MHR","2900000",103);