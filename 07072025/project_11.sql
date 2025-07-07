-- ✅ 11. University Course Capacity Tracker

CREATE DATABASE UniversityDB;
USE UniversityDB;

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    max_capacity INT CHECK (max_capacity > 0)
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    course_id INT,
    student_name VARCHAR(100),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Courses VALUES 
(1, 'Computer Science', 3),
(2, 'Mathematics', 2);

INSERT INTO Enrollments VALUES 
(101, 1, 'Alice'),
(102, 1, 'Bob'),
(103, 1, 'Charlie'),
(104, 2, 'David');

SELECT c.course_id, c.course_name, COUNT(e.enrollment_id) AS enrolled
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id;

SELECT course_id
FROM Enrollments
GROUP BY course_id
HAVING COUNT(*) >= (
    SELECT max_capacity FROM Courses WHERE course_id = Enrollments.course_id
);

-- Attempt to insert only if capacity is not full
INSERT INTO Enrollments
SELECT 105, 2, 'Eve'
WHERE (
    SELECT COUNT(*) FROM Enrollments WHERE course_id = 2
) < (
    SELECT max_capacity FROM Courses WHERE course_id = 2
);
