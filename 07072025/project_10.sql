-- ✅ 10. Customer Loyalty Points System

CREATE DATABASE CustomerDB;
USE CustomerDB;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

CREATE TABLE Purchases (
    purchase_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2),
    purchase_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Points (
    point_id INT PRIMARY KEY,
    customer_id INT,
    points_earned INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Customers VALUES 
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie');

INSERT INTO Purchases VALUES 
(101, 1, 5000, '2025-07-01'),
(102, 1, 3000, '2025-07-02'),
(103, 2, 7000, '2025-07-03'),
(104, 3, 2000, '2025-07-04');

SELECT customer_id, SUM(amount) AS total_spent
FROM Purchases
GROUP BY customer_id;

SELECT customer_id,
       CASE
           WHEN SUM(amount) >= 10000 THEN 'Platinum'
           WHEN SUM(amount) >= 5000 THEN 'Gold'
           ELSE 'Silver'
       END AS loyalty_level
FROM Purchases
GROUP BY customer_id;

SELECT customer_id
FROM Purchases
GROUP BY customer_id
HAVING SUM(amount) = (
    SELECT MAX(total_amt) 
    FROM (
        SELECT customer_id, SUM(amount) AS total_amt 
        FROM Purchases 
        GROUP BY customer_id
    ) AS totals
);

START TRANSACTION;

INSERT INTO Points VALUES 
(201, 1, 80),
(202, 2, 120);

COMMIT;
