-- ============================================================================
-- Lesson 2 · Section 6: Keys and Table Relationships Practice
-- Demonstrating: Primary Key, Foreign Key, Unique Key, and Composite Key
-- Compatible with PostgreSQL, DBeaver, and Supabase
-- ============================================================================

-- Clean up existing tables in reverse dependency order
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;

-- 1. Table with Primary Key & Unique Key
CREATE TABLE students (
    student_id INT PRIMARY KEY,              -- Primary Key
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE                -- Unique Key
);

-- 2. Table with Primary Key
CREATE TABLE courses (
    course_id VARCHAR(10) PRIMARY KEY,       -- Primary Key
    course_name VARCHAR(50) NOT NULL
);

-- 3. Bridge Table with Composite Primary Key & Foreign Keys
CREATE TABLE enrollments (
    student_id INT,
    course_id VARCHAR(10),
    enrollment_date DATE DEFAULT CURRENT_DATE,
    
    -- Composite Primary Key (student_id + course_id together identify the row)
    PRIMARY KEY (student_id, course_id),
    
    -- Foreign Keys establishing relationships
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE
);

-- ============================================================================
-- Seeding & Verifying Data
-- ============================================================================

INSERT INTO students (student_id, name, email) VALUES
(101, 'Aman', 'aman@example.com'),
(102, 'Riya', 'riya@example.com');

INSERT INTO courses (course_id, course_name) VALUES
('C01', 'Python'),
('C02', 'SQL'),
('C03', 'Web Dev');

INSERT INTO enrollments (student_id, course_id) VALUES
(101, 'C01'),
(101, 'C02'),
(102, 'C03');

-- Verification Query: Joining via Foreign Keys
SELECT 
    s.student_id,
    s.name AS student_name,
    c.course_id,
    c.course_name,
    e.enrollment_date
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;
