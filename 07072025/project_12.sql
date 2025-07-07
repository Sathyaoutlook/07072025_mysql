-- ✅ 12. Hotel Room Reservation and Cancellation

CREATE DATABASE HotelDB;
USE HotelDB;

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_type VARCHAR(50)
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    room_id INT,
    customer_id INT,
    check_in DATE,
    check_out DATE,
    status VARCHAR(20),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Rooms VALUES 
(1, 'Deluxe'),
(2, 'Suite'),
(3, 'Standard');

INSERT INTO Customers VALUES 
(101, 'Alice'),
(102, 'Bob'),
(103, 'Charlie');

INSERT INTO Bookings VALUES 
(1001, 1, 101, '2025-07-05', '2025-07-07', 'Confirmed'),
(1002, 2, 102, '2025-07-06', '2025-07-09', 'Confirmed'),
(1003, 1, 103, '2025-07-07', '2025-07-10', 'Cancelled');

SELECT * FROM Bookings 
WHERE check_in BETWEEN '2025-07-05' AND '2025-07-08';

SELECT * FROM Bookings 
WHERE room_id = 1 AND status != 'Cancelled' AND
      ('2025-07-07' BETWEEN check_in AND check_out 
       OR '2025-07-10' BETWEEN check_in AND check_out);

START TRANSACTION;

DELETE FROM Bookings WHERE booking_id = 1003;
ROLLBACK;

SELECT booking_id,
       CASE
           WHEN status = 'Confirmed' THEN 'Active Booking'
           WHEN status = 'Cancelled' THEN 'Cancelled Booking'
           ELSE 'Unknown'
       END AS booking_status
FROM Bookings;
