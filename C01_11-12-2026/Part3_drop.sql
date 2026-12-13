
CREATE TABLE temp_test (
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

INSERT INTO temp_test VALUES (1, 'MySQL testing');

DROP TABLE temp_test;

SHOW TABLES;

#Q17
DROP TABLE IF EXISTS department_copy;
SHOW TABLES;
-- IF EXISTS checks if the table already exists, if it does the statement will function


-- Explanation:
-- IF EXISTS prevents an error when the table
-- does not exist.
-- It is useful when running a script multiple times.


-- Q18: Why DROP TABLE department fails

-- Do not execute this statement:
-- DROP TABLE department;

-- Explanation:
-- The student table has a FOREIGN KEY referencing department.
--
-- Safe steps:
-- 1. Back up important data.
-- 2. Identify the foreign key name using SHOW CREATE TABLE student.
-- 3. Drop the foreign key constraint from student.
-- 4. Drop the department table if it is no longer needed.
-- 5. Recreate the relationship if required.