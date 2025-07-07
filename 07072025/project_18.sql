-- ✅ 18. Daily Sales Comparison Report

CREATE DATABASE SalesReportDB;
USE SalesReportDB;

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100)
);

CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    quantity INT,
    sale_date DATE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Products VALUES 
(1, 'Laptop'),
(2, 'Mobile'),
(3, 'Tablet');

INSERT INTO Sales VALUES 
(101, 1, 10, '2025-07-06'),
(102, 2, 15, '2025-07-06'),
(103, 1, 20, '2025-07-07'),
(104, 2, 5, '2025-07-07'),
(105, 3, 8, '2025-07-07');

SELECT p.product_name,
       COALESCE(s1.total_qty, 0) AS yesterday_sales,
       COALESCE(s2.total_qty, 0) AS today_sales,
       CASE
           WHEN COALESCE(s2.total_qty, 0) > COALESCE(s1.total_qty, 0) THEN 'Increased'
           WHEN COALESCE(s2.total_qty, 0) < COALESCE(s1.total_qty, 0) THEN 'Decreased'
           ELSE 'No Change'
       END AS trend
FROM Products p
LEFT JOIN (
    SELECT product_id, SUM(quantity) AS total_qty
    FROM Sales
    WHERE sale_date = DATE_SUB(CURDATE(), INTERVAL 1 DAY)
    GROUP BY product_id
) s1 ON p.product_id = s1.product_id
LEFT JOIN (
    SELECT product_id, SUM(quantity) AS total_qty
    FROM Sales
    WHERE sale_date = CURDATE()
    GROUP BY product_id
) s2 ON p.product_id = s2.product_id
ORDER BY (COALESCE(s2.total_qty, 0) - COALESCE(s1.total_qty, 0)) DESC;
