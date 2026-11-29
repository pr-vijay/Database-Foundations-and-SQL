-- ============================================================================
-- Chapter 2 · Section 2: SELECT, AS Aliases, and LIMIT Practice
-- Demonstrating: Full retrieval, Column projection, Aliases, and Capped results
-- ============================================================================

-- 1. Fetch all columns and rows
SELECT * 
FROM students;

-- 2. Fetch specific columns (Projection)
SELECT student_id, name, city 
FROM students;

-- 3. Output aliasing using AS
SELECT 
    student_id AS id,
    name AS student_name,
    city AS student_city
FROM students;

-- 4. Restricting returned rows with LIMIT
SELECT student_id, name, city 
FROM students 
LIMIT 3;
