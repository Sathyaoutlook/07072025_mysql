-- ✅ 20. Online Examination Result Portal

CREATE DATABASE ExamDB;
USE ExamDB;

CREATE TABLE Candidates (
    candidate_id INT PRIMARY KEY,
    candidate_name VARCHAR(100)
);

CREATE TABLE Exams (
    exam_id INT PRIMARY KEY,
    subject VARCHAR(100)
);

CREATE TABLE Results (
    result_id INT PRIMARY KEY,
    candidate_id INT,
    exam_id INT,
    score INT,
    FOREIGN KEY (candidate_id) REFERENCES Candidates(candidate_id),
    FOREIGN KEY (exam_id) REFERENCES Exams(exam_id)
);

INSERT INTO Candidates VALUES 
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie');

INSERT INTO Exams VALUES 
(101, 'Math'),
(102, 'Science');

INSERT INTO Results VALUES 
(1001, 1, 101, 85),
(1002, 2, 101, 90),
(1003, 3, 101, 75),
(1004, 1, 102, 88),
(1005, 2, 102, 70),
(1006, 3, 102, 55);

SELECT c.candidate_name, e.subject, r.score
FROM Results r
JOIN Candidates c ON r.candidate_id = c.candidate_id
JOIN Exams e ON r.exam_id = e.exam_id;

SELECT candidate_id,
       PERCENT_RANK() OVER (PARTITION BY exam_id ORDER BY score) AS percentile
FROM Results;

SELECT result_id,
       CASE
           WHEN score >= 60 THEN 'Pass'
           ELSE 'Fail'
       END AS status
FROM Results;

SELECT c.candidate_name, SUM(r.score) AS total_score
FROM Results r
JOIN Candidates c ON r.candidate_id = c.candidate_id
GROUP BY c.candidate_id
ORDER BY total_score DESC;
