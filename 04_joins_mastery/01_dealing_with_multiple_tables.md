# 🔗 Lesson 1: Dealing With Multiple Tables
## SQL & Operational Data Systems — Chapter 1

> **9 Sections · ~55 min · 5 Activities**  
> **Covers:** Why multiple tables exist, normalization, subqueries, all JOIN types, execution order, and choosing the right JOIN.

---

## 🎯 Lesson Outcomes

By the end of this lesson you can:
- Understand why relational databases use multiple related tables
- Explain how normalization helps reduce redundancy
- Understand and use **subqueries** (scalar and multi-row)
- Differentiate between scalar subqueries and subqueries used with `IN`
- Use subqueries with aggregates, inside `WHERE`, `FROM`, and `SELECT`
- Understand and apply all major JOIN types
- Use `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `FULL OUTER JOIN`, `CROSS JOIN`, and `SELF JOIN`
- Join more than two tables
- Understand the **logical execution flow** of a JOIN query

---

## 📐 The Dataset Used in This Lesson

The lesson uses a **shop / school hybrid schema** with two domains:

### Domain A — Shop (Normalization Example)
```sql
-- Single-table PROBLEM (before normalization)
CREATE TABLE customer_orders (
    customer_name VARCHAR(100),
    email         VARCHAR(100),
    product_name  VARCHAR(100),
    quantity      INT,
    price         INT
);
```
**Problem:** Aman's name + email repeats for every order → Data redundancy, inconsistency, update & deletion problems.

### Domain B — Normalized Shop Tables
```sql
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
```
Each customer is stored **once**. Orders link back via `customer_id` (Foreign Key).

### Domain C — Students / Courses / Enrollments (Subqueries + JOINs)
```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    city       VARCHAR(100) NOT NULL,
    marks      INT NOT NULL,
    mentor_id  INT REFERENCES students(student_id)   -- Self-referencing FK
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
```

**Sample Data:**

| student_id | name | city | marks | mentor_id |
| :---: | :--- | :--- | :---: | :---: |
| 101 | Aman | Delhi | 90 | NULL |
| 102 | Riya | Mumbai | 80 | 101 |
| 103 | Kabir | Pune | 70 | 101 |
| 104 | Neha | Delhi | 60 | 102 |

| course_id | course_name |
| :---: | :--- |
| C01 | Python |
| C02 | SQL |
| C03 | Web Development |
| C04 | Data Science |

| enrollment_id | student_id | course_id |
| :---: | :---: | :---: |
| 1 | 101 | C01 |
| 2 | 101 | C02 |
| 3 | 102 | C03 |
| 4 | 103 | C01 |

> **Key observation:** Neha (104) is NOT enrolled in any course — she shows up in `LEFT JOIN` but not `INNER JOIN`.

---

## 1️⃣ Why Many Tables?

Relational databases use **multiple tables** so each entity is stored separately:

| Table | What it stores |
| :--- | :--- |
| `customers` | Customer details (name, email) |
| `products` | Product details (name, price) |
| `orders` | Order header info (date, customer FK) |
| `order_items` | Line items inside each order |
| `payments` | Payment records per order |

**Problems with one big table:**
- 🔁 **Data redundancy** — same data repeated
- ⚠️ **Data inconsistency** — repeats can disagree
- 🛠️ **Update problems** — must update many rows
- 🗑️ **Deletion problems** — deleting one record may lose unrelated info

---

## 2️⃣ Normalization

**Normalization** = organizing data into multiple related tables to reduce duplication and improve consistency.

| Why it helps | Explanation |
| :--- | :--- |
| 🔁 Reduces redundancy | Same data not repeated |
| 🤝 Improves consistency | Updates happen in one place |
| 🎯 Improves accuracy | Fewer chances of conflicting records |
| 🏗️ Improves structure | Each table stores focused information |
| 🔗 Supports relationships | Tables connected via keys |

> **Key rule:** Each customer is stored once in `customers`. Orders reference them via `customer_id` as a **Foreign Key**.

---

## 3️⃣ Subqueries

A **subquery** is a query written **inside** another SQL query.
- Also called the **inner query** (the outer query uses its result)

```
Inner Query → Produces a result → Outer Query uses that result
```

### Syntax Pattern:
```sql
SELECT column_name
FROM table_name
WHERE column_name = (
    SELECT column_name
    FROM another_table
    WHERE condition
);
```

### Example 1: Subquery Returning a Single Value
```sql
-- Find the student with the highest student_id
SELECT *
FROM students
WHERE student_id = (
    SELECT MAX(student_id)
    FROM students
);
```

### Example 2: Subquery Returning Multiple Values
```sql
-- Find all students enrolled in at least one course
SELECT *
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM enrollments
);
```

### Example 3: Subquery Using Another Table
```sql
-- Find all enrollments for the Python course
SELECT *
FROM enrollments
WHERE course_id = (
    SELECT course_id
    FROM courses
    WHERE course_name = 'Python'
);
```

### Example 4: Nested Subquery
```sql
-- Find students enrolled in the Python course (two-level nesting)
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
```

---

## 4️⃣ Subquery Placement: Aggregates, FROM, and SELECT

### In WHERE with Aggregate (most common)
```sql
-- Students scoring above average
SELECT *
FROM students
WHERE marks > (
    SELECT AVG(marks)
    FROM students
);
```

### In FROM (Derived Table / Inline View)
```sql
-- Subquery acting as a temporary table
SELECT *
FROM (
    SELECT
        city,
        COUNT(*) AS total_students
    FROM students
    GROUP BY city
) AS city_summary;
```

### In SELECT (Scalar Subquery per row)
```sql
-- Show each student's marks alongside the class average
SELECT
    name,
    marks,
    (
        SELECT AVG(marks)
        FROM students
    ) AS class_average
FROM students;
```

### Scalar vs Multi-Row Subqueries

| Type | Returns | Operator |
| :--- | :--- | :--- |
| **Scalar subquery** | 1 column, at most 1 row (zero rows → `NULL`) | `=`, `>`, `<` |
| **Multi-row subquery** | 1 column, any number of rows | `IN`, `NOT IN` |

---

## 5️⃣ JOIN Basics (INNER JOIN)

A **JOIN** combines rows from two tables using a matching condition (`ON`).

### INNER JOIN Syntax:
```sql
SELECT columns
FROM table1
JOIN table2
ON table1.common_column = table2.common_column;
```

### INNER JOIN Example:
```sql
SELECT
    s.student_id,
    s.name,
    e.course_id
FROM students AS s
INNER JOIN enrollments AS e
ON s.student_id = e.student_id;
```

**Result:** Only students with enrollments.

| student_id | name | course_id |
| :---: | :--- | :--- |
| 101 | Aman | C01 |
| 101 | Aman | C02 |
| 102 | Riya | C03 |
| 103 | Kabir | C01 |

> **Neha is excluded** — she has no matching row in `enrollments`.

---

## 6️⃣ Outer JOINs & CROSS JOIN

### LEFT JOIN — Preserve All Left Rows
```sql
SELECT
    s.student_id,
    s.name,
    e.course_id
FROM students AS s
LEFT JOIN enrollments AS e
ON s.student_id = e.student_id;
```

| student_id | name | course_id |
| :---: | :--- | :--- |
| 101 | Aman | C01 |
| 101 | Aman | C02 |
| 102 | Riya | C03 |
| 103 | Kabir | C01 |
| **104** | **Neha** | **NULL** ← Preserved! |

---

### RIGHT JOIN — Preserve All Right Rows
```sql
SELECT
    e.course_id,
    c.course_name
FROM enrollments AS e
RIGHT JOIN courses AS c
ON e.course_id = c.course_id;
```

| course_id | course_name |
| :--- | :--- |
| C01 | Python |
| C01 | Python |
| C02 | SQL |
| C03 | Web Development |
| **NULL** | **Data Science** ← No enrollment, still appears |

---

### FULL OUTER JOIN — Everything from Both Sides
```sql
SELECT
    s.student_id,
    s.name,
    e.course_id
FROM students AS s
FULL OUTER JOIN enrollments AS e
ON s.student_id = e.student_id;
```
Returns all matching + all unmatched from both sides. Columns on the missing side → `NULL`.

---

### CROSS JOIN — All Combinations (M × N)
```sql
SELECT
    s.name,
    c.course_name
FROM students AS s
CROSS JOIN courses AS c;
```
4 students × 4 courses = **16 rows** (every possible pair).

> [!WARNING]
> CROSS JOIN on large tables can produce billions of rows. Use with care.

---

## 7️⃣ SELF JOIN & Multi-Table Joins

### SELF JOIN (Same table, two aliases)
```sql
-- Match students with their mentors
SELECT
    s.name AS student_name,
    m.name AS mentor_name
FROM students AS s
JOIN students AS m
ON s.mentor_id = m.student_id;
```

| student_name | mentor_name |
| :--- | :--- |
| Riya | Aman |
| Kabir | Aman |
| Neha | Riya |

> Aman has no mentor (`mentor_id = NULL`) so he is excluded by the INNER JOIN. Use `LEFT JOIN` to include him.

---

### Multi-Table JOIN (3 Tables Chained)
```sql
-- Display student name + course name via enrollments bridge table
SELECT
    s.name,
    c.course_name
FROM students AS s
INNER JOIN enrollments AS e
ON s.student_id = e.student_id
INNER JOIN courses AS c
ON e.course_id = c.course_id;
```

| name | course_name |
| :--- | :--- |
| Aman | Python |
| Aman | SQL |
| Riya | Web Development |
| Kabir | Python |

---

## 8️⃣ Logical Execution Order of a JOIN Query

```sql
SELECT  s.name, c.course_name         -- 7
FROM    students AS s                  -- 1
JOIN    enrollments AS e               -- 2
ON      s.student_id = e.student_id    -- 3
JOIN    courses AS c                   -- 4
ON      e.course_id = c.course_id      -- 5
WHERE   s.city = 'Delhi'               -- 6
ORDER BY s.name;                       -- 8
```

| Step | Clause | What happens |
| :---: | :--- | :--- |
| 1 | `FROM students` | Start with the students table |
| 2 | `JOIN enrollments` | Connect students with enrollment records |
| 3 | `ON` | Keep only rows where `student_id` matches |
| 4 | `JOIN courses` | Connect enrollments with courses |
| 5 | `ON` | Keep only rows where `course_id` matches |
| 6 | `WHERE` | Filter: only students from Delhi |
| 7 | `SELECT` | Choose required columns |
| 8 | `ORDER BY` | Sort the final result |

> [!IMPORTANT]
> **Written order:** `SELECT → FROM → JOIN → ON → WHERE → ORDER BY`  
> **Logical execution order:** `FROM → JOIN → ON → WHERE → SELECT → ORDER BY`

---

## 9️⃣ Finding Unmatched Records & Choosing the Right JOIN

### Anti-Join: Finding Unmatched Records
```sql
-- Students NOT enrolled in any course
SELECT
    s.student_id,
    s.name
FROM students AS s
LEFT JOIN enrollments AS e
ON s.student_id = e.student_id
WHERE e.student_id IS NULL;
```

**Output:**
| student_id | name |
| :---: | :--- |
| 104 | Neha |

---

### Which JOIN to Use?

| JOIN | Use When | Example Scenario |
| :--- | :--- | :--- |
| **`INNER JOIN`** | Only need records existing in BOTH tables | Customers who placed orders |
| **`LEFT JOIN`** | Left table is primary; keep ALL its rows | All customers, including those with no orders |
| **`RIGHT JOIN`** | Right table is primary; keep ALL its rows | All courses, including those with no enrollments |
| **`FULL OUTER JOIN`** | Need matched AND unmatched from BOTH sides | Compare records from two systems, find gaps |
| **`CROSS JOIN`** | Every row of A must pair with every row of B | Product × store-location combinations |
| **`SELF JOIN`** | Rows in the same table are related | Employees and their managers / students and mentors |

---

## 🏁 Lesson Challenge (5 Questions)

| # | Question | Answer |
| :---: | :--- | :--- |
| 1 | What does normalization mainly reduce? | **Data redundancy and inconsistency** |
| 2 | A subquery returns multiple values. Which operator fits? | **`IN`** |
| 3 | Which JOIN keeps all rows from the left table? | **`LEFT JOIN`** |
| 4 | In logical processing order, WHERE runs… | **After JOIN and ON, before SELECT** |
| 5 | Which JOIN matches employees with managers in the same table? | **`SELF JOIN`** |

---

## 📌 Key Concepts Cheatsheet

| Concept | One-line Summary |
| :--- | :--- |
| **Normalization** | Organize into related tables → reduce duplication → link with keys |
| **Subquery** | A query inside another query; inner query runs first |
| **Scalar Subquery** | Returns 1 value; use with `=`, `>`, `<` |
| **Multi-row Subquery** | Returns many rows; use with `IN` or `NOT IN` |
| **INNER JOIN** | Only matching rows from both tables |
| **LEFT JOIN** | All rows from left + matching from right; `NULL` for misses |
| **RIGHT JOIN** | All rows from right + matching from left; `NULL` for misses |
| **FULL OUTER JOIN** | All rows from both; `NULL` on the missing side |
| **CROSS JOIN** | M × N rows — all combinations; no `ON` needed |
| **SELF JOIN** | Same table twice with different aliases |
| **Anti-Join pattern** | `LEFT JOIN` + `WHERE right_key IS NULL` = find unmatched rows |
| **Execution order** | `FROM → JOIN → ON → WHERE → SELECT → ORDER BY` |
