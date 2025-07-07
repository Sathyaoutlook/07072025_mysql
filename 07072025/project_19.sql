-- ✅ 19. Multi-Store Product Consistency Checker

CREATE DATABASE InventoryDB;
USE InventoryDB;

CREATE TABLE StoreA_Inventory (
    product_id INT,
    product_name VARCHAR(100)
);

CREATE TABLE StoreB_Inventory (
    product_id INT,
    product_name VARCHAR(100)
);

INSERT INTO StoreA_Inventory VALUES 
(1, 'Laptop'),
(2, 'Mouse'),
(3, 'Keyboard');

INSERT INTO StoreB_Inventory VALUES 
(1, 'Laptop'),
(2, 'Mouse'),
(4, 'Monitor');


SELECT * FROM StoreA_Inventory
INTERSECT
SELECT * FROM StoreB_Inventory;


SELECT * FROM StoreA_Inventory
EXCEPT
SELECT * FROM StoreB_Inventory;


SELECT * FROM StoreB_Inventory
EXCEPT
SELECT * FROM StoreA_Inventory;


SELECT product_id, COUNT(*) AS count
FROM (
    SELECT product_id FROM StoreA_Inventory
    UNION ALL
    SELECT product_id FROM StoreB_Inventory
) AS combined
GROUP BY product_id
HAVING COUNT(*) > 2;


START TRANSACTION;
SET SQL_SAFE_UPDATES = 0;
UPDATE StoreB_Inventory SET product_name = 'Keyboard' WHERE product_id = 4;
COMMIT;


