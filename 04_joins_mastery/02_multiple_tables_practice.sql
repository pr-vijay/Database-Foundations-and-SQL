-- ==============================================================================
-- Lesson 1: Dealing With Multiple Tables
-- SQL & Operational Data Systems — Chapter 1
-- Full practice SQL: Normalization, Subqueries, and all JOIN types
-- Compatible with PostgreSQL. Notes on SQLite differences included.
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- SECTION 1 & 2: Setup — Normalized Shop Tables
-- ------------------------------------------------------------------------------

DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS customer_orders;

-- Single-table PROBLEM (before normalization)
CREATE TABLE customer_orders (
    customer_name VARCHAR(100),
    email         VARCHAR(100),
    product_name  VARCHAR(100),
    quantity      INT,
    price         INT
);
INSERT INTO customer_orders (customer_name, email, product_name, quantity, price) VALUES
    ('Aman', 'aman@example.com', 'Laptop', 1, 55000),
    ('Aman', 'aman@example.com', 'Mouse',  2, 700),
    ('Riya', 'riya@example.com', 'Keyboard', 1, 1200);

-- ✅ Normalized Schema
CREATE TABLE customers (
    customer_id   INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email         VARCHAR(100)
);

CREATE TABLE orders (
    order_id    INT PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    order_date  DATE
);

CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(100),
    price        INT
);

CREATE TABLE order_items (
    order_id   INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity   INT,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id   INT NOT NULL REFERENCES orders(order_id),
    amount     INT
);

-- Seed normalized data
INSERT INTO customers (customer_id, customer_name, email) VALUES
    (1, 'Aman', 'aman@example.com'),
    (2, 'Riya', 'riya@example.com');

INSERT INTO orders (order_id, customer_id, order_date) VALUES
    (1, 1, '2025-01-10'),
    (2, 1, '2025-01-12'),
    (3, 2, '2025-01-12');

INSERT INTO products (product_id, product_name, price) VALUES
    (1, 'Laptop',   55000),
    (2, 'Mouse',    700),
    (3, 'Keyboard', 1200);

INSERT INTO order_items (order_id, product_id, quantity) VALUES
    (1, 1, 1),
    (2, 2, 2),
    (3, 3, 1);

INSERT INTO payments (payment_id, order_id, amount) VALUES
    (1, 1, 55000),
    (2, 2, 1400),
    (3, 3, 1200);

-- ------------------------------------------------------------------------------
-- SECTION 3 & 4: Setup — Students / Courses / Enrollments
-- ------------------------------------------------------------------------------

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    city       VARCHAR(100) NOT NULL,
    marks      INT NOT NULL,
    mentor_id  INT REFERENCES students(student_id)
);

CREATE TABLE courses (
    course_id   VARCHAR(3)   PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id    INT NOT NULL REFERENCES students(student_id),
    course_id     VARCHAR(3) NOT NULL REFERENCES courses(course_id),
    UNIQUE (student_id, course_id)
);

INSERT INTO students (student_id, name, city, marks, mentor_id) VALUES
    (101, 'Aman',  'Delhi',   90, NULL),
    (102, 'Riya',  'Mumbai',  80, 101),
    (103, 'Kabir', 'Pune',    70, 101),
    (104, 'Neha',  'Delhi',   60, 102);

INSERT INTO courses (course_id, course_name) VALUES
    ('C01', 'Python'),
    ('C02', 'SQL'),
    ('C03', 'Web Development'),
    ('C04', 'Data Science');

INSERT INTO enrollments (enrollment_id, student_id, course_id) VALUES
    (1, 101, 'C01'),
    (2, 101, 'C02'),
    (3, 102, 'C03'),
    (4, 103, 'C01');

-- ==============================================================================
-- SECTION 3: SUBQUERIES
-- ==============================================================================

-- Subquery 1: Returning a single value (scalar subquery)
-- Find the student with the highest student_id
SELECT *
FROM students
WHERE student_id = (
    SELECT MAX(student_id)
    FROM students
);

-- Subquery 2: Returning multiple values (IN)
-- Find all students enrolled in at least one course
SELECT *
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM enrollments
);

-- Subquery 3: Subquery using another table
-- Find all enrollments for the Python course
SELECT *
FROM enrollments
WHERE course_id = (
    SELECT course_id
    FROM courses
    WHERE course_name = 'Python'
);

-- Subquery 4: Nested subquery
-- Find students enrolled in the Python course
SELECT *
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM enrollments
    WHERE course_id = (
        SELECT course_id
        FROM courses
        WHERE course_name = 'Python'
    )
);

-- ==============================================================================
-- SECTION 4: SUBQUERIES WITH AGGREGATES & PLACEMENT
-- ==============================================================================

-- Subquery with aggregate in WHERE
-- Students scoring above the class average
SELECT *
FROM students
WHERE marks > (
    SELECT AVG(marks)
    FROM students
);

-- Subquery inside FROM (Derived Table / Inline View)
SELECT *
FROM (
    SELECT
        city,
        COUNT(*) AS total_students
    FROM students
    GROUP BY city
) AS city_summary;

-- Subquery inside SELECT (scalar subquery per row)
SELECT
    name,
    marks,
    (
        SELECT AVG(marks)
        FROM students
    ) AS class_average
FROM students;

-- ==============================================================================
-- SECTION 5: INNER JOIN
-- ==============================================================================

-- INNER JOIN: Students with their enrollments (Neha excluded — no enrollment)
SELECT
    s.student_id,
    s.name,
    e.course_id
FROM students AS s
INNER JOIN enrollments AS e
ON s.student_id = e.student_id;

-- ==============================================================================
-- SECTION 6: OUTER JOINS & CROSS JOIN
-- ==============================================================================

-- LEFT JOIN: All students with their enrollments (Neha → NULL)
SELECT
    s.student_id,
    s.name,
    e.course_id
FROM students AS s
LEFT JOIN enrollments AS e
ON s.student_id = e.student_id;

-- RIGHT JOIN: All courses, including Data Science (no enrollment → NULL)
SELECT
    e.course_id,
    c.course_name
FROM enrollments AS e
RIGHT JOIN courses AS c
ON e.course_id = c.course_id;

-- FULL OUTER JOIN: All students + all enrollments (PostgreSQL native)
SELECT
    s.student_id,
    s.name,
    e.course_id
FROM students AS s
FULL OUTER JOIN enrollments AS e
ON s.student_id = e.student_id;

-- CROSS JOIN: Every student × every course (4 × 4 = 16 rows)
SELECT
    s.name,
    c.course_name
FROM students AS s
CROSS JOIN courses AS c;

-- ==============================================================================
-- SECTION 7: SELF JOIN & MULTI-TABLE JOINS
-- ==============================================================================

-- SELF JOIN: Match students with their mentors
-- Note: Uses INNER JOIN, so Aman (mentor_id = NULL) is excluded
SELECT
    s.name AS student_name,
    m.name AS mentor_name
FROM students AS s
JOIN students AS m
ON s.mentor_id = m.student_id;

-- SELF JOIN with LEFT JOIN: Include Aman (no mentor → NULL)
SELECT
    s.name AS student_name,
    COALESCE(m.name, '— No Mentor —') AS mentor_name
FROM students AS s
LEFT JOIN students AS m
ON s.mentor_id = m.student_id;

-- Three-table JOIN: Student name + course name via enrollments
SELECT
    s.name,
    c.course_name
FROM students AS s
INNER JOIN enrollments AS e
ON s.student_id = e.student_id
INNER JOIN courses AS c
ON e.course_id = c.course_id;

-- ==============================================================================
-- SECTION 8: LOGICAL EXECUTION ORDER DEMONSTRATION
-- ==============================================================================

-- Full query demonstrating FROM → JOIN → ON → WHERE → SELECT → ORDER BY
SELECT
    s.name,
    c.course_name
FROM students AS s
JOIN enrollments AS e
ON s.student_id = e.student_id
JOIN courses AS c
ON e.course_id = c.course_id
WHERE s.city = 'Delhi'
ORDER BY s.name;

-- ==============================================================================
-- SECTION 9: FINDING UNMATCHED RECORDS & ANTI-JOIN PATTERN
-- ==============================================================================

-- Anti-Join: Students with NO enrollments
SELECT
    s.student_id,
    s.name
FROM students AS s
LEFT JOIN enrollments AS e
ON s.student_id = e.student_id
WHERE e.student_id IS NULL;
-- Result: Neha (104)
