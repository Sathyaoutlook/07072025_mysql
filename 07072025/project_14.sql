-- ✅ 14. Complaint and Ticketing System

CREATE DATABASE SupportDB;
USE SupportDB;

CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100)
);

CREATE TABLE Tickets (
    ticket_id INT PRIMARY KEY,
    user_id INT,
    issue TEXT,
    raised_at DATETIME,
    status VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Responses (
    response_id INT PRIMARY KEY,
    ticket_id INT,
    reply TEXT,
    responded_at DATETIME,
    FOREIGN KEY (ticket_id) REFERENCES Tickets(ticket_id)
);

INSERT INTO Users VALUES 
(1, 'Alice'),
(2, 'Bob');

INSERT INTO Tickets VALUES 
(101, 1, 'Unable to login', '2025-07-01 09:00:00', 'Open'),
(102, 2, 'Payment issue', '2025-07-02 10:30:00', 'Closed');

INSERT INTO Responses VALUES 
(201, 101, 'Reset your password', '2025-07-01 10:00:00'),
(202, 102, 'Issue resolved', '2025-07-02 11:00:00');

SELECT u.user_name, t.issue, t.raised_at, r.reply, r.responded_at
FROM Users u
JOIN Tickets t ON u.user_id = t.user_id
JOIN Responses r ON t.ticket_id = r.ticket_id;

SELECT * FROM Tickets 
WHERE raised_at BETWEEN '2025-07-01 00:00:00' AND '2025-07-02 23:59:59'
ORDER BY raised_at;

START TRANSACTION;

INSERT INTO Responses VALUES 
(203, 101, 'Please try again later', '2025-07-01 12:00:00'),
(204, 102, 'We are investigating further', '2025-07-02 12:30:00');

COMMIT;

SELECT ticket_id,
       CASE
           WHEN status = 'Open' THEN 'Pending'
           WHEN status = 'Closed' THEN 'Resolved'
           ELSE 'Unknown'
       END AS ticket_status
FROM Tickets;
