-- ============================================================================
-- Lesson 2 · Section 4: DDL Commands Hands-on Practice
-- Demonstrating: CREATE, ALTER (ADD/TYPE/DROP), RENAME, TRUNCATE, and DROP
-- Compatible with PostgreSQL, DBeaver, and Supabase
-- ============================================================================

-- 1. CREATE: Build new table
DROP TABLE IF EXISTS student_details;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

-- 2. ALTER: Add column
ALTER TABLE students 
ADD COLUMN email VARCHAR(100);

-- 3. ALTER: Modify column data type length
ALTER TABLE students 
ALTER COLUMN name TYPE VARCHAR(100);

-- 4. ALTER: Drop column
ALTER TABLE students 
DROP COLUMN email;

-- 5. RENAME: Rename table
ALTER TABLE students 
RENAME TO student_details;

-- 6. RENAME: Rename column
ALTER TABLE student_details 
RENAME COLUMN city TO location;

-- 7. TRUNCATE: Empty all records while keeping schema structure
TRUNCATE TABLE student_details;

-- 8. DROP: Remove table structure completely
DROP TABLE student_details;
