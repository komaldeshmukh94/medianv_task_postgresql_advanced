# SQL Transactions

A **transaction** in SQL is a sequence of one or more SQL statements executed as a single unit.  
Transactions ensure **data integrity** and follow the **ACID properties**:

- **A – Atomicity:** All operations succeed or none.  
- **C – Consistency:** Database moves from one valid state to another.  
- **I – Isolation:** Transactions do not interfere with each other.  
- **D – Durability:** Once committed, changes are permanent.  

---

## Key Transaction Commands

| Command         | Description |
|-----------------|-------------|
| `BEGIN` / `START TRANSACTION` | Start a new transaction |
| `COMMIT`        | Save changes permanently |
| `ROLLBACK`      | Undo changes if something goes wrong |
| `SAVEPOINT`     | Create a point to roll back to within a transaction |

---

## Complete Example

```sql
-- Create table and insert sample data
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    account_name VARCHAR(50),
    balance DECIMAL(10,2)
);

INSERT INTO accounts (account_id, account_name, balance) VALUES
(1, 'Alice', 1000.00),
(2, 'Bob', 1500.00);

-- =========================
-- 1. Basic Transaction: Transfer 200 from Alice to Bob
-- =========================
BEGIN;

UPDATE accounts
SET balance = balance - 200
WHERE account_id = 1;

UPDATE accounts
SET balance = balance + 200
WHERE account_id = 2;

COMMIT;

-- =========================
-- 2. Transaction with ROLLBACK
-- =========================
BEGIN;

UPDATE accounts
SET balance = balance - 500
WHERE account_id = 1;

-- Something goes wrong, rollback
ROLLBACK;

-- =========================
-- 3. Transaction with SAVEPOINT
-- =========================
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
