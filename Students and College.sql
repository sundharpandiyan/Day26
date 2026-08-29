-- LEFT JOIN AND RIGHT JOIN ASSIGNMENT
-- STUDENTS AND COLLEGE

-- 1. Drop Tables if Already Exists

DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS College;

-- 2. Create College Table

CREATE TABLE College (
    college_id INT PRIMARY KEY,
    college_name VARCHAR(100),
    course VARCHAR(100)
);

-- 3. Create Students Table

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    college_id INT
);

-- 4. Insert College Details

INSERT INTO College (college_id, college_name, course)
VALUES
(101, 'ABC College', 'Computer Science'),
(102, 'XYZ College', 'Information Technology'),
(103, 'National College', 'Electronics'),
(104, 'Global College', 'Mechanical');

-- 5. Insert Student Details

INSERT INTO Students (student_id, student_name, college_id)
VALUES
(1, 'Arun', 101),
(2, 'Bala', 102),
(3, 'Kumar', 101),
(4, 'Rahul', 103),
(5, 'Suresh', NULL);

-- 6. Display Students Table

SELECT * FROM Students;

-- 7. Display College Table

SELECT * FROM College;

-- 8. LEFT JOIN
-- Display all Students and
-- matching College details

SELECT
    Students.student_id,
    Students.student_name,
    Students.college_id,
    College.college_name,
    College.course
FROM Students
LEFT JOIN College
ON Students.college_id = College.college_id;

-- 9. RIGHT JOIN
-- Display all Colleges and
-- matching Student details

SELECT
    Students.student_id,
    Students.student_name,
    College.college_id,
    College.college_name,
    College.course
FROM Students
RIGHT JOIN College
ON Students.college_id = College.college_id;