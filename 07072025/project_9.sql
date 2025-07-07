-- ✅ 9. Student Marks & Rank Processing System

CREATE DATABASE StudentDB;
USE StudentDB;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100)
);

CREATE TABLE Subjects (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100)
);

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    subject_id INT,
    score INT CHECK (score >= 0),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id)
);

INSERT INTO Students VALUES 
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie');

INSERT INTO Subjects VALUES 
(101, 'Math'),
(102, 'Science');

INSERT INTO Marks VALUES 
(1001, 1, 101, 90),
(1002, 1, 102, 85),
(1003, 2, 101, 70),
(1004, 2, 102, 75),
(1005, 3, 101, 88),
(1006, 3, 102, 92);

SELECT s.student_id, s.student_name, SUM(m.score) AS total_marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
GROUP BY s.student_id;

SELECT student_id, RANK() OVER (ORDER BY SUM(score) DESC) AS rank_position
FROM Marks
GROUP BY student_id;

SELECT student_id, subject_id, score,
       CASE
           WHEN score >= 90 THEN 'A'
           WHEN score >= 75 THEN 'B'
           WHEN score >= 60 THEN 'C'
           ELSE 'D'
       END AS grade
FROM Marks;
