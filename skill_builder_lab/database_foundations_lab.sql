-- ==============================================================================
-- Skill Builder Lab: Database Foundations
-- 10 Foundational SQL Queries for SQLite / PostgreSQL
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- Baseline Schema & Setup (Colab Equivalent)
-- ------------------------------------------------------------------------------
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS students_test;

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT,
    city TEXT,
    age INTEGER,
    marks INTEGER
);

INSERT INTO students VALUES 
    (101, 'Aman', 'Delhi', 21, 85),
    (102, 'Riya', 'Mumbai', 22, 92),
    (103, 'Kabir', 'Pune', 20, 76),
    (104, 'Neha', 'Delhi', 23, 88),
    (105, 'Arjun', 'Mumbai', 21, 65),
    (106, 'Sara', 'Delhi', 22, 92);

-- ------------------------------------------------------------------------------
-- Question 1: Create a Students Table (CREATE TABLE)
-- ------------------------------------------------------------------------------
-- Create table students_test with specified column types and primary key.
CREATE TABLE students_test (
    student_id INTEGER PRIMARY KEY,
    name TEXT,
    city TEXT,
    age INTEGER,
    marks INTEGER
);

-- ------------------------------------------------------------------------------
-- Question 2: Insert Student Records (INSERT INTO)
-- ------------------------------------------------------------------------------
-- Insert 3 rows into students_test.
INSERT INTO students_test (student_id, name, city, age, marks)
VALUES 
    (201, 'Meera', 'Delhi', 21, 81),
    (202, 'Rahul', 'Mumbai', 22, 74),
    (203, 'Karan', 'Pune', 20, 89);

-- ------------------------------------------------------------------------------
-- Question 3: Display Specific Student Information (SELECT columns)
-- ------------------------------------------------------------------------------
-- Display only name and city of all students from students table.
SELECT name, city
FROM students;

-- ------------------------------------------------------------------------------
-- Question 4: Find Students from Delhi (WHERE clause)
-- ------------------------------------------------------------------------------
-- Display all columns for students residing in Delhi.
SELECT *
FROM students
WHERE city = 'Delhi';

-- ------------------------------------------------------------------------------
-- Question 5: Multiple Conditions (AND operator)
-- ------------------------------------------------------------------------------
-- Display name, age, and marks for students with marks > 80 and age >= 21.
SELECT name, age, marks
FROM students
WHERE marks > 80 AND age >= 21;

-- ------------------------------------------------------------------------------
-- Question 6: Students from Selected Cities (IN operator)
-- ------------------------------------------------------------------------------
-- Display all columns for students whose city is either Delhi or Mumbai.
SELECT *
FROM students
WHERE city IN ('Delhi', 'Mumbai');

-- ------------------------------------------------------------------------------
-- Question 7: Names Ending with 'a' (LIKE operator)
-- ------------------------------------------------------------------------------
-- Display all columns for students whose name ends with the letter 'a'.
SELECT *
FROM students
WHERE name LIKE '%a';

-- ------------------------------------------------------------------------------
-- Question 8: Marks Between 70 and 90 (BETWEEN operator)
-- ------------------------------------------------------------------------------
-- Display name and marks where marks are between 70 and 90 inclusive.
SELECT name, marks
FROM students
WHERE marks BETWEEN 70 AND 90;

-- ------------------------------------------------------------------------------
-- Question 9: Highest Marks (MAX() aggregate)
-- ------------------------------------------------------------------------------
-- Find the highest marks attained and alias the column as highest_marks.
SELECT MAX(marks) AS highest_marks
FROM students;

-- ------------------------------------------------------------------------------
-- Question 10: Count Students by City (GROUP BY and HAVING)
-- ------------------------------------------------------------------------------
-- Display city and number of students for cities with more than 1 student.
SELECT city, COUNT(*) AS number_of_students
FROM students
GROUP BY city
HAVING COUNT(*) > 1;
