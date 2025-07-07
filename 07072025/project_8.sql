-- ✅ 8. Warehouse Stock Movement System

CREATE DATABASE WarehouseDB;
USE WarehouseDB;

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100)
);

CREATE TABLE Inward (
    inward_id INT PRIMARY KEY,
    product_id INT,
    quantity INT,
    inward_date DATE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Outward (
    outward_id INT PRIMARY KEY,
    product_id INT,
    quantity INT,
    outward_date DATE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE StockLevels (
    product_id INT PRIMARY KEY,
    current_stock INT,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Products VALUES 
(1, 'Monitor'),
(2, 'Keyboard'),
(3, 'Mouse');

INSERT INTO Inward VALUES 
(101, 1, 50, '2025-07-01'),
(102, 2, 40, '2025-07-01'),
(103, 3, 60, '2025-07-01');

INSERT INTO Outward VALUES 
(201, 1, 20, '2025-07-02'),
(202, 2, 50, '2025-07-02'),
(203, 3, 10, '2025-07-02');

SELECT p.product_name, 
       COALESCE(SUM(i.quantity), 0) AS total_inward, 
       COALESCE(SUM(o.quantity), 0) AS total_outward, 
       COALESCE(SUM(i.quantity), 0) - COALESCE(SUM(o.quantity), 0) AS net_stock
FROM Products p
LEFT JOIN Inward i ON p.product_id = i.product_id
LEFT JOIN Outward o ON p.product_id = o.product_id
GROUP BY p.product_name
HAVING net_stock < 0;

SELECT p.product_id, p.product_name, i.inward_date, i.quantity AS in_qty, o.outward_date, o.quantity AS out_qty
FROM Products p
LEFT JOIN Inward i ON p.product_id = i.product_id
LEFT JOIN Outward o ON p.product_id = o.product_id;

START TRANSACTION;

UPDATE StockLevels SET current_stock = current_stock - 10 WHERE product_id = 2;
ROLLBACK;


