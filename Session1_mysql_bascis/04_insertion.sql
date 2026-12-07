/*
--------------------------------------------------
Course       : MCA SEM2
Session      : Day 01 - MySQL Basics
Topic        : insertion
Purpose      : Creates course table for college database
Author       : Alwin
Date         : 02-12-2026
--------------------------------------------------
*/

-- inserting values into department table
INSERT INTO department
(department_name, building)
VALUES
('Computer Applications', 'Block A'),
('Commerce', 'Block B');

-- for showing the records
SELECT * FROM department;

-- inserting values into student table
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Arun Kumar', 'arun@gmail.com', 21, '2026-06-01', 1);

-- to show the student record
SELECT * FROM student;


