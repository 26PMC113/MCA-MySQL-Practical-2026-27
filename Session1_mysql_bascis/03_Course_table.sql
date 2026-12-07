/*
--------------------------------------------------
Course       : MCA SEM2
Session      : Day 01 - MySQL Basics
Topic        : Table Creation
Purpose      : Creates course table for college database
Author       : Alwin
Date         : 02-12-2026
--------------------------------------------------
*/


/*
Purpose:
Creates a course table to maintain
course information.

Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. DEFAULT
6. CHECK

*/

-- Creating a course table
CREATE TABLE course
(
	course_ID INT PRIMARY KEY AUTO_INCREMENT,
    
    course_name VARCHAR(50) NOT NULL,
    
    course_code VARCHAR(10) UNIQUE,
    
    course_duration INT CHECK (course_duration>0),
    
    course_fee DECIMAL(10, 2) CHECK (course_fee >= 0),
    
    course_status VARCHAR(10) DEFAULT 'ACTIVE'
);

-- Shows the created table's structure
DESCRIBE course;