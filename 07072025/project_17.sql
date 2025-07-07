-- ✅ 17. Insurance Claim Verification System

CREATE DATABASE InsuranceDB;
USE InsuranceDB;
CREATE TABLE Plans (
    plan_id INT PRIMARY KEY,
    holder_name VARCHAR(100)
);

CREATE TABLE Requests (
    request_id INT PRIMARY KEY,
    plan_id INT,
    amount_requested DECIMAL(10,2) CHECK (amount_requested <= 100000),
    docs_attached BOOLEAN,
    FOREIGN KEY (plan_id) REFERENCES Plans(plan_id)
);

INSERT INTO Plans VALUES 
(11, 'Nisha'),
(12, 'Ravi'),
(13, 'Leena');

INSERT INTO Requests VALUES 
(301, 11, 48000, TRUE),
(302, 12, 70000, FALSE),
(303, 13, 99999.99, TRUE);

SELECT * FROM Requests 
WHERE docs_attached IS NULL OR docs_attached = FALSE;

SELECT r.request_id, p.holder_name, r.amount_requested, r.docs_attached
FROM Requests r
JOIN Plans p ON r.plan_id = p.plan_id;

SELECT AVG(amount_requested) AS avg_requested
FROM Requests;


