-- ✅ 7. E-Commerce Refund and Payment System

CREATE DATABASE EcomDB;
USE EcomDB;

-- Create Orders table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    order_status VARCHAR(20)
);

-- Create Payments table
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- Create Refunds table
CREATE TABLE Refunds (
    refund_id INT PRIMARY KEY,
    order_id INT,
    refund_amount DECIMAL(10,2),
    refund_reason VARCHAR(100),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- Insert sample Orders
INSERT INTO Orders VALUES
(1, 'Arun', 'Completed'),
(2, 'Sita', 'Completed'),
(3, 'Rohan', 'Cancelled');

-- Insert sample Payments
INSERT INTO Payments VALUES
(101, 1, 1000.00, '2025-07-01'),
(102, 2, 500.00, '2025-07-02');

-- ✅ Subquery: Check eligible orders for refund
SELECT order_id FROM Orders WHERE order_status = 'Completed';

-- ✅ Transaction: Delete order and insert refund
START TRANSACTION;
DELETE FROM Orders WHERE order_id = 2;
INSERT INTO Refunds VALUES (201, 2, 500.00, 'Product Defect');
COMMIT;

-- ✅ Refund summary with JOIN
SELECT r.refund_id, o.customer_name, r.refund_amount, r.refund_reason
FROM Refunds r
JOIN Orders o ON r.order_id = o.order_id;

-- ✅ Categorize refund reason with CASE
SELECT refund_id, refund_reason,
       CASE
           WHEN refund_reason LIKE '%Defect%' THEN 'Product Issue'
           WHEN refund_reason LIKE '%Delay%' THEN 'Delivery Issue'
           ELSE 'Other'
       END AS refund_category
FROM Refunds;
