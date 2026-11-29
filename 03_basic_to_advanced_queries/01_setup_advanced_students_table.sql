-- ============================================================================
-- SQL & Operational Data Systems · Advanced SELECT Queries & Filtering
-- Section 1: Canonical 6-Row Students Setup Table
-- ============================================================================

DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    age INT,
    marks INT
);

INSERT INTO students (student_id, name, city, age, marks) VALUES 
(101, 'Aman', 'Delhi', 21, 85),
(102, 'Riya', 'Mumbai', 22, 92),
(103, 'Kabir', 'Pune', 20, 76),
(104, 'Neha', 'Delhi', 23, 88),
(105, 'Arjun', 'Mumbai', 21, 65),
(106, 'Sara', 'Delhi', 22, 92);

-- Verification: Display all 6 records
SELECT * FROM students;
