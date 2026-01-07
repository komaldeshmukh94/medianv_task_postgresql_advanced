CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,          -- PRIMARY KEY
    dept_name VARCHAR(100) NOT NULL,      -- NOT NULL
    dept_code VARCHAR(10) UNIQUE,         -- UNIQUE
    status VARCHAR(20) DEFAULT 'active'   -- DEFAULT
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,               -- PRIMARY KEY
    emp_name VARCHAR(100) NOT NULL,           -- NOT NULL
    salary NUMERIC(10,2) CHECK (salary > 0),  -- CHECK
    joining_date DATE DEFAULT CURRENT_DATE,  -- DEFAULT
    dept_id INT NOT NULL,                     -- NOT NULL

    CONSTRAINT fk_department
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- Valid department
INSERT INTO departments (dept_name, dept_code)
VALUES ('Human Resources', 'HR');

-- Valid employee
INSERT INTO employees (emp_name, salary, dept_id)
VALUES ('Komal', 50000, 1);


