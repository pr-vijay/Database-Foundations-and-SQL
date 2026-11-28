-- ============================================================================
-- Chapter 1 · Lesson 1 & 2: Students, Courses & Enrollments Relational Schema
-- Demonstrates: DDL, Primary Keys, Foreign Keys, Unique & Check Constraints,
-- Composite Keys, and Many-to-Many Relationships.
-- ============================================================================

-- Clean up previous tables in reverse order of foreign key dependencies
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;

-- 1. Students Table (Entity 1)
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    date_of_birth DATE NOT NULL,
    major TEXT DEFAULT 'Computer Science',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Courses Table (Entity 2)
CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY AUTOINCREMENT,
    course_code TEXT UNIQUE NOT NULL,        -- e.g., 'CS101', 'DBMS201'
    course_title TEXT NOT NULL,
    credits INTEGER NOT NULL CHECK(credits BETWEEN 1 AND 6),
    department TEXT NOT NULL
);

-- 3. Enrollments Table (Bridge Table for Many-to-Many Relationship)
-- A student can take many courses; a course can have many students.
CREATE TABLE enrollments (
    enrollment_id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    enrollment_date DATE DEFAULT CURRENT_DATE,
    grade TEXT CHECK(grade IN ('A+', 'A', 'B+', 'B', 'C', 'F', 'IN_PROGRESS')),
    -- Referential Integrity Constraints
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE,
    -- Composite Unique Constraint: Prevents a student from enrolling in the same course twice!
    UNIQUE(student_id, course_id)
);

-- ============================================================================
-- DML: Seeding Relational Data
-- ============================================================================

-- Seed Students
INSERT INTO students (first_name, last_name, email, date_of_birth, major) VALUES
('Vijay', 'P R', 'vijay@example.com', '2004-05-15', 'Computer Science'),
('Aarav', 'Sharma', 'aarav.s@example.com', '2003-11-20', 'Information Tech'),
('Sneha', 'Reddy', 'sneha.r@example.com', '2004-02-10', 'Data Science'),
('Priya', 'Patel', 'priya.p@example.com', '2003-08-05', 'Computer Science'),
('Rahul', 'Verma', 'rahul.v@example.com', '2004-12-01', 'Artificial Intelligence');

-- Seed Courses
INSERT INTO courses (course_code, course_title, credits, department) VALUES
('CS101', 'Programming in Python & Java', 4, 'Computer Science'),
('DBMS201', 'Database Foundations & PostgreSQL', 4, 'Information Tech'),
('DS301', 'Data Structures & Algorithms', 4, 'Computer Science'),
('AI401', 'Machine Learning & Neural Networks', 3, 'Artificial Intelligence'),
('MATH101', 'Discrete Mathematics', 3, 'Mathematics');

-- Seed Enrollments
INSERT INTO enrollments (student_id, course_id, enrollment_date, grade) VALUES
(1, 1, '2025-01-10', 'A+'),
(1, 2, '2025-01-10', 'A+'),
(1, 3, '2025-01-11', 'A'),
(2, 2, '2025-01-10', 'B+'),
(2, 4, '2025-01-12', 'A'),
(3, 1, '2025-01-10', 'A'),
(3, 2, '2025-01-11', 'A+'),
(3, 4, '2025-01-15', 'IN_PROGRESS'),
(4, 3, '2025-01-11', 'B'),
(5, 1, '2025-01-12', 'A');

-- ============================================================================
-- Verification Query: 3-Table Relational Join
-- ============================================================================
SELECT 
    s.student_id,
    s.first_name || ' ' || s.last_name AS student_full_name,
    c.course_code,
    c.course_title,
    c.credits,
    e.enrollment_date,
    e.grade
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id
ORDER BY s.student_id, c.course_code;
