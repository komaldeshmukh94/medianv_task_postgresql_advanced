# SQL Joins

In SQL, **joins** are used to combine rows from two or more tables based on a related column between them. Joins allow you to fetch related data from multiple tables in a single query.

---

## Example Tables

We will use two example tables for all examples:

### Table: `employees`

| emp_id | emp_name  | dept_id |
|--------|-----------|---------|
| 1      | Alice     | 101     |
| 2      | Bob       | 102     |
| 3      | Charlie   | 101     |
| 4      | David     | 103     |
| 5      | Eve       | NULL    |

### Table: `departments`

| dept_id | dept_name       |
|---------|----------------|
| 101     | HR             |
| 102     | Engineering    |
| 103     | Sales          |
| 104     | Marketing      |

---

## 1. INNER JOIN

- Returns rows that have **matching values in both tables**.

```sql
SELECT e.emp_id, e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```




## 2.Left JOIN

-Returns all rows from the left table (employees) and matched rows from the right table (departments).If there is no match, NULL is returned for right table columns.

```sql
SELECT e.emp_id, e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

## 3.RIGHT JOIN (RIGHT OUTER JOIN)

-Returns all rows from the right table (departments) and matched rows from the left table (employees).If there is no match, NULL is returned for the left table.

```
SELECT e.emp_id, e.emp_name, d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;
```

## 4.FULL OUTER JOIN

-Returns all rows from both tables.If there is no match, the missing side will contain NULL.

```
SELECT e.emp_id, e.emp_name, d.dept_name
FROM employees e
FULL OUTER JOIN departments d
ON e.dept_id = d.dept_id;
```

## 5.Cross Join
--Returns the Cartesian product of both tables (all possible combination).

```SELECT e.emp_name, d.dept_name
FROM employees e
CROSS JOIN departments d;```
```

## 6.Self Join
--A table joined with itself.Useful to compare rows within the same table.

```
SELECT e1.emp_name AS Employee1, e2.emp_name AS Employee2, e1.dept_id
FROM employees e1
INNER JOIN employees e2
ON e1.dept_id = e2.dept_id
AND e1.emp_id <> e2.emp_id;
```



