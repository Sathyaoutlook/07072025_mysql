-- ✅ 6. Bank Transaction Verifier

CREATE DATABASE BankDB;
USE BankDB;

CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    holder_name VARCHAR(100),
    balance DECIMAL(10,2) NOT NULL
);

CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    type VARCHAR(10) CHECK (type IN ('debit', 'credit')),
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);

INSERT INTO Accounts VALUES 
(1, 'Alice', 5000),
(2, 'Bob', 8000),
(3, 'Charlie', 3000);

INSERT INTO Transactions VALUES 
(101, 1, 1000, 'debit'),
(102, 1, 2000, 'credit'),
(103, 2, 1500, 'debit'),
(104, 3, 1200, 'credit');

SELECT a.account_id, a.holder_name, 
       SUM(CASE WHEN t.type = 'debit' THEN t.amount ELSE 0 END) AS total_debits,
       SUM(CASE WHEN t.type = 'credit' THEN t.amount ELSE 0 END) AS total_credits
FROM Accounts a
JOIN Transactions t ON a.account_id = t.account_id
GROUP BY a.account_id;

START TRANSACTION;

UPDATE Accounts SET balance = balance - 500 WHERE account_id = 1;
SAVEPOINT before_credit;
UPDATE Accounts SET balance = balance + 500 WHERE account_id = 2;
ROLLBACK TO before_credit;
COMMIT;
