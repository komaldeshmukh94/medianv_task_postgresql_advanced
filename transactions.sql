-- 1. Create table and insert sample data

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    account_name VARCHAR(50),
    balance DECIMAL(10,2)
);

INSERT INTO accounts (account_id, account_name, balance) VALUES
(1, 'Alice', 1000.00),
(2, 'Bob', 1500.00);

-- 2. Basic Transaction: Transfer 200 from Alice to Bob
BEGIN;

UPDATE accounts
SET balance = balance - 200
WHERE account_id = 1;

UPDATE accounts
SET balance = balance + 200
WHERE account_id = 2;
COMMIT;


-- 3. Transaction with ROLLBACK
BEGIN;

UPDATE accounts
SET balance = balance - 500
WHERE account_id = 1;

-- Something goes wrong, rollback
ROLLBACK;

-- 4. Transaction with SAVEPOINT
BEGIN;

UPDATE accounts
SET balance = balance - 100
WHERE account_id = 1;

SAVEPOINT deduct1;

UPDATE accounts
SET balance = balance + 100
WHERE account_id = 2;

-- Rollback only the last step
ROLLBACK TO deduct1;

COMMIT;
