-- ============================================================================
-- Lesson 2 · Section 2: Supabase / PostgreSQL Students Practice Table
-- Commands: DDL (CREATE TABLE) and DML (INSERT) with DQL (SELECT)
-- ============================================================================

-- Clean up if table already exists
DROP TABLE IF EXISTS students;

-- Step 1: Create Table
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    course VARCHAR(50),
    marks INT
);

-- Step 2: Insert Sample Data
INSERT INTO students (student_id, student_name, course, marks) VALUES
(1, 'Rahul', 'Data Science', 85),
(2, 'Priya', 'Web Development', 92),
(3, 'Aman', 'Data Analytics', 78),
(4, 'Sneha', 'Data Science', 88),
(5, 'Rohit', 'Web Development', 74);

-- Step 3: Retrieve Stored Records
SELECT * FROM students;
