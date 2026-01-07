#Constraints in Postgresql

Constraints are rules applied to table columns to ensure **data integrity, consistency, and correctness** in a database.

They restrict the type of data that can be inserted, updated, or deleted.


## Why constraints are important
-Maintain accuracy of data.
-Prevent invalid or duplicate records.

## Types of Constraints in PostgreSQL

- PRIMARY KEY
- FOREIGN KEY
- UNIQUE
- NOT NULL
- CHECK
- DEFAULT

# PRIMARY KEY
-Primary Key is used to uniquely identify each row (record) in a table.

# Foreign Key
-Foreign Key 
-A Foreign Key is a constraint that enforces a relationship between two tables by referencing the Primary Key of another table.

# Unique
-A UNIQUE constraint ensures that all values in a column or a group of columns are different and prevents duplicate entries in a table.

# NOT NULL
-The NOT NULL constraint ensures that a column cannot contain NULL values and must always have a value.

# CHECK
The CHECK constraint enforces a condition on column values to ensure that data meets specific rules.

# DEFAULT
The DEFAULT constraint assigns a predefined value to a column when no value is provided during insertion.





