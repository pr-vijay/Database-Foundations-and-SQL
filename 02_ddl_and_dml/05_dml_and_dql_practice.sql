-- ============================================================================
-- Lesson 2 · Section 5: DML and DQL Hands-on Practice
-- Demonstrating: INSERT (Create), SELECT (Read), UPDATE (Update), DELETE (Delete)
-- Compatible with PostgreSQL, DBeaver, and Supabase
-- ============================================================================

-- Setup fresh students table
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

-- 1. DML: INSERT records
INSERT INTO students (student_id, name, city) VALUES
(101, 'Aman', 'Delhi'),
(102, 'Riya', 'Mumbai'),
(103, 'Kabir', 'Pune');

-- 2. DQL: SELECT queries
-- View all records
SELECT * FROM students;

-- View specific columns
SELECT name, city FROM students;

-- Filter records with WHERE
SELECT * FROM students WHERE city = 'Mumbai';

-- 3. DML: UPDATE record (Aman's city to Ahmedabad)
UPDATE students 
SET city = 'Ahmedabad' 
WHERE student_id = 101;

-- Verify the update
SELECT * FROM students WHERE student_id = 101;

-- 4. DML: DELETE record (Kabir)
DELETE FROM students 
WHERE student_id = 103;

-- Verify final remaining records
SELECT * FROM students;
