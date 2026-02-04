-- ==========================================================
-- File:        SQL_1.1_Basic_Topics.sql
-- Topic:       Introduction to SQL Basics
-- Author:      Ananda Ranganathan Harikrishnan
-- Purpose:     Cover foundational SQL concepts including
--              databases, tables, and syntax essentials.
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
*/

-- Single line comments
--
show character set;
-- Basic Queries
show databases;
-- Create database query
CREATE DATABASE Dummy;
-- drop/remove/delete database
DROP DATABASE Dummy;
DROP SCHEMA Dummy;
use dummy;
create table dummytable (
 id int primary key,
 name varchar(30)
 );
 select * from dummytable;
show databases;
-- Warning error if record runs 
DROP SCHEMA IF EXISTS DUMMY;


CREATE DATABASE Dummy;
USE DUMMY;
CREATE TABLE dummy (
  Emp_id INT PRIMARY KEY,
  Emp_first_name VARCHAR (30),
  Emp_last_name VARCHAR (30),
  Emp_email_id VARCHAR (30),
  Emp_phone BIGINT (10),
Emp_address VARCHAR (100));
INSERT INTO dummy
VALUES
  (1, 'araind', "Gokul", "aravidgo@gmail.com", 8976654432, "20/1,yamunai street,erord"),
  (2, 'arun', "kowshik", "arunkow@gmail.com", 8976654222, "20/1,yamunai street,cbe");
  
SELECT
  * 
FROM
  Dummy;