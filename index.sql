CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(100),
    email VARCHAR(150),
    city VARCHAR(50)
);

-- Insert sample data
INSERT INTO students (student_name, email, city)
VALUES
('Amit', 'amit@gmail.com', 'Pune'),
('Komal', 'komal@gmail.com', 'Mumbai'),
('Riya', 'riya@gmail.com', 'Delhi'),
('Rahul', 'rahul@gmail.com', 'Pune');

-- Query without index (full table scan)
SELECT * FROM students WHERE email = 'komal@gmail.com';

-- CREATE INDEX
CREATE INDEX idx_students_email
ON students(email);

-- Query after index creation (uses index)
SELECT * FROM students WHERE email = 'komal@gmail.com';

-- COMPOSITE INDEX (MULTIPLE COLUMNS)
CREATE INDEX idx_students_city_name
ON students(city, student_name);

-- Query using composite index
SELECT * FROM students
WHERE city = 'Pune' AND student_name = 'Rahul';
