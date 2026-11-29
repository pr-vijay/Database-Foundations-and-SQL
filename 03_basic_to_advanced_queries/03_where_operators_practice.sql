-- ============================================================================
-- Chapter 2 · Section 3: WHERE and Comparison Operators Practice
-- Demonstrating: =, !=, >, <, >=, <= on the 6-row students table
-- ============================================================================

-- 1. Exact equality filter
SELECT student_id, name, city
FROM students
WHERE student_id = 102;

-- 2. Inequality filter (<> or !=)
SELECT name, city 
FROM students 
WHERE city != 'Delhi';

-- 3. Greater than filter (> 80 marks)
SELECT name, marks
FROM students
WHERE marks > 80;

-- 4. Greater than or equal to filter (>= 85 marks)
SELECT name, marks
FROM students
WHERE marks >= 85;

-- 5. Less than filter (< 22 age)
SELECT name, age
FROM students
WHERE age < 22;

-- 6. Less than or equal to filter (<= 21 age)
SELECT name, age
FROM students
WHERE age <= 21;
