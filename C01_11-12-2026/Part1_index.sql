USE college_db;

SHOW TABLES;

DESCRIBE student;
DESCRIBE department;
DESCRIBE course;




-- Q1
CREATE INDEX idx_student_name
ON student(student_name);

SHOW INDEX FROM student;


-- Q2
CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

SHOW INDEX FROM course;

INSERT INTO course (course_name, course_code, course_duration, course_fee)
VALUES
('Python', 'CS101', 6, 5000),
('Java', 'CS101', 6, 6000);

-- Error: Duplicate key name 'idx_course_code'
-- A unique index doesn't accept duplicate values

#Q3
CREATE INDEX idx_dept_status
ON student(department_id, status);

SHOW INDEX FROM student;

SELECT * FROM student
WHERE department_id = 1 AND status = 'Active';

#Q4
DROP INDEX idx_student_name ON student;
SHOW INDEX FROM student;

-- Verify idx_student_name is no longer displayed.


-- Q5: PRIMARY KEY vs UNIQUE INDEX

-- PRIMARY KEY:
-- 1. Only one PRIMARY KEY is allowed per table.
-- 2. NULL values are not allowed.
--
-- UNIQUE INDEX:
-- 1. Multiple UNIQUE indexes are allowed per table.
-- 2. Multiple NULL values are allowed in MySQL.