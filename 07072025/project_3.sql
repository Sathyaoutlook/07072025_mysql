-- ✅ 3. Retail Order Summary Dashboard

CREATE DATABASE RetailDB;
USE RetailDB;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE OrderItems (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Customers VALUES 
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie');

INSERT INTO Products VALUES 
(101, 'Keyboard', 1200),
(102, 'Mouse', 600),
(103, 'Monitor', 7000);

INSERT INTO Orders VALUES 
(1001, 1, '2025-07-01'),
(1002, 2, '2025-07-01'),
(1003, 1, '2025-07-02');

INSERT INTO OrderItems VALUES 
(1, 1001, 101, 2),
(2, 1001, 102, 1),
(3, 1002, 103, 1),
(4, 1003, 101, 1),
(5, 1003, 103, 1);

SELECT o.order_id, c.customer_name, o.order_date, p.product_name, oi.quantity, p.price, (oi.quantity * p.price) AS total
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN OrderItems oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id;

SELECT order_date, SUM(oi.quantity * p.price) AS daily_sales, COUNT(DISTINCT o.order_id) AS total_orders
FROM Orders o
JOIN OrderItems oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
GROUP BY order_date;

SELECT product_name
FROM Products
WHERE product_id = (
    SELECT product_id
    FROM OrderItems
    GROUP BY product_id
    ORDER BY SUM(quantity) DESC
    LIMIT 1
);

SELECT DISTINCT customer_name
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
ORDER BY customer_name, o.order_date;
