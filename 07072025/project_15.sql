-- ✅ 15. Transport Route and Booking Analyzer

CREATE DATABASE TransportDB;
USE TransportDB;

CREATE TABLE Routes (
    route_id INT PRIMARY KEY,
    origin VARCHAR(100),
    destination VARCHAR(100)
);

CREATE TABLE Buses (
    bus_id INT PRIMARY KEY,
    route_id INT,
    bus_number VARCHAR(50),
    FOREIGN KEY (route_id) REFERENCES Routes(route_id)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    bus_id INT,
    passenger_name VARCHAR(100),
    booking_date DATE,
    FOREIGN KEY (bus_id) REFERENCES Buses(bus_id)
);

INSERT INTO Routes VALUES 
(1, 'Chennai', 'Bangalore'),
(2, 'Delhi', 'Agra');

INSERT INTO Buses VALUES 
(101, 1, 'TN01AA1234'),
(102, 2, 'DL02BB5678');

INSERT INTO Bookings VALUES 
(1001, 101, 'Alice', '2025-07-05'),
(1002, 101, 'Bob', '2025-07-05'),
(1003, 101, 'Charlie', '2025-07-06'),
(1004, 102, 'David', '2025-07-05');

SELECT route_id
FROM Bookings b
JOIN Buses bs ON b.bus_id = bs.bus_id
GROUP BY route_id
ORDER BY COUNT(*) DESC
LIMIT 1;

SELECT r.origin, r.destination, COUNT(bk.booking_id) AS total_bookings
FROM Routes r
JOIN Buses b ON r.route_id = b.route_id
JOIN Bookings bk ON b.bus_id = bk.bus_id
GROUP BY r.route_id;

SELECT b.booking_id, b.passenger_name, r.origin, r.destination, b.booking_date
FROM Bookings b
JOIN Buses bs ON b.bus_id = bs.bus_id
JOIN Routes r ON bs.route_id = r.route_id;

START TRANSACTION;

DELETE FROM Bookings WHERE booking_id = 1004;
ROLLBACK;
