/*
--------------------------------------------------
Course       : MCA SEM2
Session      : Day 01 - Assignment
Topic        : library database and table creation
Purpose      : Creating a database named library and tables book ,member
Author       : Alwin
Date         : 02-12-2026
---------------------------------------------


Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. DEFAULT
6. CHECK
*/

-- creating the database
CREATE DATABASE IF NOT EXISTS library_db;

-- Select the database for subsequent operations
USE library_db;

-- book table creation
CREATE TABLE book
(
	book_id int PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(50) NOT NULL,
    isbn VARCHAR(10) UNIQUE,
    price int check(price>0),
    publication_year int check(publication_year>=1900)
);

-- view table structure
desc book;

-- member table creation
CREATE TABLE members
(
	member_id int PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(30) NOT NULL,
    email VARCHAR(40) unique,
    membership_type VARCHAR(25) default 'Regular',
    age int check(age>=18)
);

-- view the tables
desc book;
desc members;
show tables;








