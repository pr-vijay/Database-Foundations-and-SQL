-- ============================================================================
-- Chapter 2: Advanced SELECT Queries & Filtering Master Script
-- Tested against students table in PostgreSQL / DBeaver / SQLite
-- ============================================================================

-- 1. Logical Combination (AND, OR, BETWEEN, IN)
SELECT * FROM students WHERE city = 'Delhi' AND marks >= 85;
SELECT * FROM students WHERE city = 'Delhi' OR city = 'Mumbai';
SELECT * FROM students WHERE marks BETWEEN 80 AND 90;
SELECT * FROM students WHERE student_id IN (101, 102, 103);
SELECT * FROM students WHERE (city = 'Delhi' OR city = 'Mumbai') AND marks >= 85;

-- 2. Pattern Matching & Distinct
SELECT * FROM students WHERE name LIKE 'A%';
SELECT * FROM students WHERE name LIKE '%a%';
SELECT * FROM students WHERE name LIKE 'R_y_';
SELECT DISTINCT city FROM students;
SELECT DISTINCT city, age FROM students;

-- 3. Sorting & Ordering
SELECT * FROM students ORDER BY marks DESC;
SELECT * FROM students ORDER BY marks DESC, name ASC;

-- 4. Aggregate Functions
SELECT COUNT(*) AS total_students FROM students;
SELECT COUNT(DISTINCT city) AS unique_cities FROM students;
SELECT SUM(marks) AS total_marks FROM students;
SELECT AVG(marks) AS avg_marks FROM students;
SELECT MIN(marks) AS min_marks FROM students;
SELECT MAX(marks) AS max_marks FROM students;

-- 5. Categorical Grouping & Group Filtering
SELECT city, COUNT(*) AS student_count FROM students GROUP BY city;
SELECT city, AVG(marks) AS avg_marks FROM students GROUP BY city;
SELECT city, AVG(marks) AS avg_marks FROM students GROUP BY city HAVING AVG(marks) > 80;
SELECT city, COUNT(*) AS student_count FROM students GROUP BY city HAVING COUNT(*) > 1;

-- 6. Combining WHERE and HAVING
SELECT city, COUNT(*) AS high_scorers 
FROM students 
WHERE marks > 80 
GROUP BY city;

-- 7. Full Query Lifecycle (Combining Every Clause)
SELECT
    city,
    AVG(marks) AS average_marks
FROM students
WHERE age >= 20
GROUP BY city
HAVING AVG(marks) >= 80
ORDER BY average_marks DESC
LIMIT 3;
