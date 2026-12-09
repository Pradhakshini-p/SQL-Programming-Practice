USE placement_practice;

-- INNER JOIN: students with their department names
SELECT s.student_name, d.department_name
FROM students AS s
INNER JOIN departments AS d
    ON s.department_id = d.department_id;

-- LEFT JOIN: all students, including those without enrollments
SELECT s.student_name, e.course_name
FROM students AS s
LEFT JOIN enrollments AS e
    ON s.student_id = e.student_id;

-- Count students in each department
SELECT d.department_name, COUNT(s.student_id) AS student_count
FROM departments AS d
LEFT JOIN students AS s
    ON d.department_id = s.department_id
GROUP BY d.department_name;

-- Average CGPA by department
SELECT d.department_name, ROUND(AVG(s.cgpa), 2) AS average_cgpa
FROM departments AS d
INNER JOIN students AS s
    ON d.department_id = s.department_id
GROUP BY d.department_name;

-- Departments with average CGPA above 8
SELECT d.department_name, ROUND(AVG(s.cgpa), 2) AS average_cgpa
FROM departments AS d
INNER JOIN students AS s
    ON d.department_id = s.department_id
GROUP BY d.department_name
HAVING AVG(s.cgpa) > 8;

-- Total course fees collected by course
SELECT course_name, SUM(course_fee) AS total_fees
FROM enrollments
GROUP BY course_name
ORDER BY total_fees DESC;
