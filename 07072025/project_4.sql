-- ✅ 4. Library Borrowing Management System

CREATE DATABASE LibraryDB;
USE LibraryDB;

-- Create Books table
CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    available BOOLEAN DEFAULT TRUE
);

-- Create Members table
CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100)
);

-- Create BorrowRecords table
CREATE TABLE BorrowRecords (
    record_id INT PRIMARY KEY,
    book_id INT,
    member_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

-- Insert sample books
INSERT INTO Books VALUES 
(1, 'Database Systems', TRUE),
(2, 'Networking Basics', TRUE);

-- Insert sample members
INSERT INTO Members VALUES 
(101, 'Ravi'),
(102, 'Anita');

-- ✅ STEP 1: Check book availability
-- (Run this SELECT manually. If available = TRUE, proceed to next steps)
SELECT book_id, title, available FROM Books WHERE book_id = 1;

-- ✅ STEP 2: If available = TRUE, borrow the book
-- Insert new borrow record
INSERT INTO BorrowRecords VALUES (201, 1, 101, CURDATE(), NULL);

-- Update book availability to FALSE
UPDATE Books SET available = FALSE WHERE book_id = 1;

-- ✅ STEP 3: Find overdue books (books not returned yet)
SELECT * FROM BorrowRecords
WHERE return_date IS NULL;

-- ✅ STEP 4: Find borrow records within a specific date range
SELECT * FROM BorrowRecords
WHERE borrow_date BETWEEN '2025-07-01' AND '2025-07-31';
