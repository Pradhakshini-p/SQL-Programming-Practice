-- Create a sample database and tables
CREATE DATABASE IF NOT EXISTS placement_practice;
USE placement_practice;

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    department_id INT,
    city VARCHAR(50),
    age INT CHECK (age >= 16),
    cgpa DECIMAL(3,2),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_name VARCHAR(100) NOT NULL,
    course_fee DECIMAL(8,2) NOT NULL,
    enrollment_status VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

INSERT INTO departments VALUES
(1, 'Computer Science'),
(2, 'Information Technology'),
(3, 'Artificial Intelligence');

INSERT INTO students VALUES
(101, 'Ananya', 1, 'Coimbatore', 21, 8.70),
(102, 'Kavin', 2, 'Chennai', 22, 8.10),
(103, 'Meera', 3, 'Madurai', 20, 9.10),
(104, 'Arun', 1, 'Coimbatore', 21, 7.80),
(105, 'Divya', 3, 'Salem', 22, 8.50),
(106, 'Rahul', 2, 'Trichy', 20, 7.60);

INSERT INTO enrollments VALUES
(1, 101, 'Java Programming', 2500.00, 'Completed'),
(2, 101, 'SQL Fundamentals', 1800.00, 'Active'),
(3, 102, 'Python Basics', 2000.00, 'Completed'),
(4, 103, 'Machine Learning', 3500.00, 'Active'),
(5, 104, 'SQL Fundamentals', 1800.00, 'Active'),
(6, 105, 'Java Programming', 2500.00, 'Completed');
