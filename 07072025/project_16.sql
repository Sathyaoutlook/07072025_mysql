-- ✅ 16. Sales Incentive Processor

CREATE DATABASE SalesDB;
USE SalesDB;

CREATE TABLE Salespeople (
    salesperson_id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    salesperson_id INT,
    amount DECIMAL(10,2),
    sale_date DATE,
    FOREIGN KEY (salesperson_id) REFERENCES Salespeople(salesperson_id)
);

CREATE TABLE Bonuses (
    bonus_id INT PRIMARY KEY,
    salesperson_id INT,
    bonus_amount DECIMAL(10,2),
    FOREIGN KEY (salesperson_id) REFERENCES Salespeople(salesperson_id)
);

INSERT INTO Salespeople VALUES 
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie');

INSERT INTO Sales VALUES 
(101, 1, 15000, '2025-07-01'),
(102, 1, 12000, '2025-07-02'),
(103, 2, 5000, '2025-07-02'),
(104, 3, 25000, '2025-07-02');

SELECT salesperson_id, SUM(amount) AS total_sales
FROM Sales
GROUP BY salesperson_id;

SELECT salesperson_id,
       CASE
           WHEN SUM(amount) >= 20000 THEN 'High Bonus'
           WHEN SUM(amount) >= 10000 THEN 'Medium Bonus'
           ELSE 'Low Bonus'
       END AS bonus_tier
FROM Sales
GROUP BY salesperson_id;

START TRANSACTION;

INSERT INTO Bonuses VALUES 
(201, 1, 3000),
(202, 3, 5000);

ROLLBACK;
