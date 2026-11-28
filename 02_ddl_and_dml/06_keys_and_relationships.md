# Lesson 2 · Section 6: Relationships — Keys in Relational Databases

> **Module:** Database Management Systems  
> **Chapter 1:** Database Foundations  
> **Lesson 2:** Fundamentals of SQL Commands  
> **Topic:** Primary Keys, Foreign Keys, Unique Keys, and Composite Keys

---

## 🔑 What is a Key?

In relational databases, a **key** is a column (or combination of columns) used to:
1. **Uniquely identify** every record within a table.
2. **Establish relationships** and enforce referential integrity between separate tables.

---

## 🏛️ The 4 Essential Keys

```
                                RELATIONAL KEYS
           ┌──────────────┬──────────────┬──────────────┬──────────────┐
           ▼              ▼              ▼              ▼
     [ Primary Key ] [ Foreign Key ] [ Unique Key ] [Composite Key]
      Unique + NOT    Connects to     No duplicates  2+ columns
      NULL in table   another table   allowed        combined as PK
```

---

### 1. 🥇 Primary Key (PK)
* **Definition:** A column (or set of columns) that uniquely identifies each row in a table.
* **Core Rules:**
  * **Must be UNIQUE** (no two rows can have the same PK).
  * **CANNOT contain `NULL`**.
  * A table can have **only ONE** primary key.
* **SQL Example:**
  ```sql
  CREATE TABLE courses (
      course_id VARCHAR(10) PRIMARY KEY,
      course_name VARCHAR(50) NOT NULL
  );
  ```

---

### 2. 🔗 Foreign Key (FK)
* **Definition:** A column in a child table that refers to the Primary Key of a parent table, establishing a verifiable relationship between them.
* **Core Rules:**
  * Links child records to parent records (e.g., you cannot enroll in a `course_id` that does not exist in `courses`).
  * **Values can repeat** (e.g., student `101` can appear multiple times in `enrollments` to take several courses).
  * Can be `NULL` (unless explicitly defined as `NOT NULL`).
* **SQL Example:**
  ```sql
  CREATE TABLE enrollments (
      enrollment_id INT PRIMARY KEY,
      student_id INT,
      course_id VARCHAR(10),
      FOREIGN KEY (student_id) REFERENCES students(student_id),
      FOREIGN KEY (course_id) REFERENCES courses(course_id)
  );
  ```

---

### ⚖️ Primary Key vs. Foreign Key

| Feature | 🥇 Primary Key | 🔗 Foreign Key |
| :--- | :--- | :--- |
| **Purpose** | Uniquely identifies a row in its own table. | Connects one table to another. |
| **Uniqueness** | Must be 100% unique. | Values **can repeat** across multiple rows. |
| **Nullability** | **Never allows NULL**. | Can allow `NULL` (unless marked `NOT NULL`). |
| **Defined in** | Defined in its own table. | Defined in child table; refers to parent PK. |
| **Example** | `students.student_id` | `enrollments.student_id` |

---

### 3. 🛡️ Unique Key (UQ)
* **Definition:** Ensures that all values in a column are distinct across the entire table.
* **Difference from Primary Key:**
  * A table can have **multiple** `UNIQUE` columns (e.g., `email`, `phone_number`, `username`).
  * A `UNIQUE` column can allow a `NULL` value (in PostgreSQL, multiple `NULL` values are permitted because `NULL != NULL`).
* **SQL Example:**
  ```sql
  CREATE TABLE students (
      student_id INT PRIMARY KEY,
      name VARCHAR(50) NOT NULL,
      email VARCHAR(100) UNIQUE
  );
  ```

---

### 4. 🧩 Composite Key
* **Definition:** A primary key made of **two or more columns combined together** to uniquely identify a record.
* **Why Use It?** Perfect for bridge/junction tables to prevent duplicate associations without needing a synthetic `id`.
* **SQL Example:**
  ```sql
  CREATE TABLE enrollments (
      student_id INT,
      course_id VARCHAR(10),
      PRIMARY KEY (student_id, course_id),
      FOREIGN KEY (student_id) REFERENCES students(student_id),
      FOREIGN KEY (course_id) REFERENCES courses(course_id)
  );
  ```
  * `(101, 'C01')` ➔ Valid
  * `(101, 'C02')` ➔ Valid (same student, different course)
  * `(101, 'C01')` ➔ **REJECTED!** (violates composite primary key)

---

## 🧠 Knowledge Check

### Question:
> **What does a foreign key do?**  
> - A) Uniquely identifies each record in its own table  
> - B) Refers to the primary key of another table and connects the two tables  
> - C) Ensures that duplicate values are not allowed in a column  

* **Answer:** **B) Refers to the primary key of another table and connects the two tables**  
* **Explanation:** A foreign key establishes a relationship and enforces referential integrity by pointing to an existing primary key in another table.
