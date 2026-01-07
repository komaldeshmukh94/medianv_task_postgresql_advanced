# Indexes in SQL (PostgreSQL)

An index is a database object used to **improve the speed of data retrieval operations** on a table.
Indexes allow the database to find rows quickly without scanning the entire table.

---

## Why Indexes are Important

- Improve SELECT query performance
- Speed up WHERE, JOIN, ORDER BY operations
- Reduce full table scans
- Enhance overall database efficiency

---

## How Indexes Work

- Indexes store column values in a structured format
- PostgreSQL uses the index to locate rows faster
- Similar to an index in a book (page number reference)

---

## Types of Indexes in PostgreSQL

- Single-column index
- Composite (multi-column) index
- Unique index
- B-tree index (default)

---

## Key Rules of Indexes

- Indexes increase read performance
- Indexes slightly reduce write performance (INSERT, UPDATE, DELETE)
- Too many indexes can slow down the database
- Indexes should be created on frequently searched columns

---

## Key Features of Indexes

- Automatically created for PRIMARY KEY and UNIQUE constraints
- Used internally by the query planner
- Improve performance without changing query syntax
- Transparent to application code

---

## When to Use Indexes

- Columns used in WHERE conditions
- Columns used in JOIN operations
- Columns used in ORDER BY or GROUP BY
- Columns with high search frequency

---

## When NOT to Use Indexes

- Small tables
- Columns with very few unique values
- Tables with frequent write operations

---

