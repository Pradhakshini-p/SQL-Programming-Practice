USE placement_practice;

-- Students whose CGPA is above the overall average
SELECT student_name, cgpa
FROM students
WHERE cgpa > (SELECT AVG(cgpa) FROM students);

-- Student(s) with the highest CGPA
SELECT student_name, cgpa
FROM students
WHERE cgpa = (SELECT MAX(cgpa) FROM students);

-- Students enrolled in SQL Fundamentals
SELECT student_name
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM enrollments
    WHERE course_name = 'SQL Fundamentals'
);

-- EXISTS: students who have at least one enrollment
SELECT s.student_name
FROM students AS s
WHERE EXISTS (
    SELECT 1
    FROM enrollments AS e
    WHERE e.student_id = s.student_id
);

-- Add a new column
ALTER TABLE students
ADD email VARCHAR(100);

-- Update a sample email
UPDATE students
SET email = 'ananya@example.com'
WHERE student_id = 101;

-- View table structure
DESCRIBE students;

-- Example transaction
START TRANSACTION;
UPDATE students
SET cgpa = 8.75
WHERE student_id = 101;
COMMIT;

-- Note: ROLLBACK can be used instead of COMMIT to undo
-- changes made within the current transaction.
