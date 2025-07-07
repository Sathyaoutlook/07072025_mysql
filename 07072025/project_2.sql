-- ✅ 2. Online Course Enrollment Report

CREATE DATABASE CourseDB;
USE CourseDB;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_title VARCHAR(100) NOT NULL
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Grades (
    grade_id INT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    score INT CHECK (score >= 0),
    FOREIGN KEY (enrollment_id) REFERENCES Enrollments(enrollment_id)
);

INSERT INTO Students VALUES 
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie'),
(4, 'Diana'),
(5, 'Eve');

INSERT INTO Courses VALUES 
(101, 'Math'),
(102, 'Science');

INSERT INTO Enrollments VALUES 
(1, 1, 101),
(2, 2, 101),
(3, 3, 101),
(4, 4, 102),
(5, 5, 102),
(6, 1, 102),
(7, 2, 102),
(8, 3, 102),
(9, 4, 101),
(10, 5, 101),
(11, 2, 101);

INSERT INTO Grades VALUES 
(1, 1, 85),
(2, 2, 78),
(3, 3, 92),
(4, 4, 70),
(5, 5, 88),
(6, 6, 76),
(7, 7, 90),
(8, 8, 83),
(9, 9, 65),
(10, 10, 77),
(11, 11, 91);

SELECT s.student_name, c.course_title, g.score
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
JOIN Grades g ON e.enrollment_id = g.enrollment_id;

SELECT student_id 
FROM Grades g
WHERE score > (
    SELECT AVG(score)
    FROM Grades g2
    WHERE g2.enrollment_id IN (
        SELECT enrollment_id
        FROM Enrollments
        WHERE course_id = (
            SELECT course_id
            FROM Enrollments
            WHERE enrollment_id = g.enrollment_id
        )
    )
);

SELECT c.course_title, COUNT(e.enrollment_id) AS total_enrollments
FROM Courses c
JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_title
HAVING COUNT(e.enrollment_id) > 10;
