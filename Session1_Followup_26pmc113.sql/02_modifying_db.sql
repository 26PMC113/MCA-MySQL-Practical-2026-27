/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : Day 01 - MySQL Basics
Topic        : Managing and Querying the college database
Purpose      : Update and Delete database
Author       : Alwin
Date         : 04-12-2026
--------------------------------------------------
*/

USE college_db;
SET SQL_SAFE_UPDATES = 0;

-- Updating a single record
UPDATE student
SET department_id = 2
WHERE student_name = 'Arun Kumar';
-- Display Output
SELECT * FROM student WHERE student_name='Arun Kuumar';

-- Update multiple records
UPDATE course
SET course_fee = course_fee * 1.10;
-- Display Output
SELECT * FROM course;


-- Delete a record
DELETE FROM student
WHERE student_name = 'Amit Singh';
-- Display output
SELECT * FROM student;


-- Safe delete practice
DELETE FROM department
WHERE department_name = 'Science';
-- Displaying Output
SELECT * FROM department;
