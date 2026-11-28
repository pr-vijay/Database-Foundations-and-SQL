# Lesson 2 · Practical Activities & Solutions

> **Module:** Database Management Systems  
> **Chapter 1:** Database Foundations  
> **Lesson 2:** Fundamentals of SQL Commands  
> **Topic:** Hands-on DDL, DML, DQL, Relational Keys, and ER Modeling Activities

---

## 🏗️ Activity 1: Create and Modify a Students Table (DDL)

```sql
-- Step 1: Create students table with Primary Key
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

-- Step 2: Add an email column
ALTER TABLE students
ADD COLUMN email VARCHAR(100);

-- Step 3: Rename city column to location
ALTER TABLE students
RENAME COLUMN city TO location;

-- Step 4: Drop the email column
ALTER TABLE students
DROP COLUMN email;
```

---

## ✏️ Activity 2: Practice DML and DQL Commands (CRUD)

```sql
-- Step 1: Insert 3 student records
INSERT INTO students (student_id, name, city) VALUES
(101, 'Aman', 'Delhi'),
(102, 'Riya', 'Mumbai'),
(103, 'Kabir', 'Pune');

-- Step 2: Display all records (DQL)
SELECT * FROM students;

-- Step 3: Display only specific columns
SELECT name, city FROM students;

-- Step 4: Update Aman's city to Ahmedabad
UPDATE students
SET city = 'Ahmedabad'
WHERE student_id = 101;

-- Step 5: Delete student Kabir (student_id = 103)
DELETE FROM students
WHERE student_id = 103;
```

---

## 🔑 Activity 3: Identify the Keys

Given three tables:
* `STUDENTS (student_id, name, email)`
* `COURSES (course_id, course_name)`
* `ENROLLMENTS (enrollment_id, student_id, course_id)`

| Question | Identified Key | Explanation |
| :--- | :--- | :--- |
| **Primary Keys** | `students.student_id`, `courses.course_id`, `enrollments.enrollment_id` | Uniquely identify records in each respective table. |
| **Foreign Keys** | `enrollments.student_id` and `enrollments.course_id` | Refer to the primary keys in `students` and `courses` tables. |
| **Possible Unique Key** | `students.email` | Prevents two students from registering with the same email address. |
| **Possible Composite Key** | `(student_id + course_id)` | Can be combined as a composite PK in `enrollments` to prevent duplicate course registrations. |

---

## 🔗 Activity 4: Create Related Tables with Foreign Keys

```sql
-- 1. Parent Table: students
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

-- 2. Parent Table: courses
CREATE TABLE courses (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL
);

-- 3. Child / Bridge Table: enrollments
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
```

---

## 📊 Activity 5: Create an ER Diagram (dbdiagram.io & DBML)

### DBML Schema:
```dbml
Table students {
  student_id int [pk]
  name varchar
  city varchar
}

Table courses {
  course_id varchar [pk]
  course_name varchar
}

Table enrollments {
  enrollment_id int [pk]
  student_id int
  course_id varchar
}

Ref: enrollments.student_id > students.student_id
Ref: enrollments.course_id > courses.course_id
```

### Questions & Verification:
* **Which line defines the relationship between enrollments and students?**  
  `Ref: enrollments.student_id > students.student_id`
* **What does the `[pk]` annotation mean in DBML?**  
  It explicitly marks the column as the **Primary Key**.
* **Relationship Cardinality:**  
  `STUDENTS (1) ────< (M) ENROLLMENTS (M) >──── (1) COURSES`
