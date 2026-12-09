USE placement_practice;

-- Display all students
SELECT * FROM students;

-- Select specific columns
SELECT student_name, city, cgpa
FROM students;

-- Filter students with CGPA greater than 8
SELECT *
FROM students
WHERE cgpa > 8.00;

-- Sort students by CGPA, highest first
SELECT student_name, cgpa
FROM students
ORDER BY cgpa DESC;

-- Find students from Coimbatore
SELECT *
FROM students
WHERE city = 'Coimbatore';

-- Find students whose names start with 'A'
SELECT *
FROM students
WHERE student_name LIKE 'A%';

-- Display unique cities
SELECT DISTINCT city
FROM students;

-- Update a student's city (example)
UPDATE students
SET city = 'Erode'
WHERE student_id = 106;

-- Delete example is commented out to preserve sample data
-- DELETE FROM students WHERE student_id = 106;
