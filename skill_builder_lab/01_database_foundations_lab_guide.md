# Skill Builder Lab: Database Foundations (10 Questions Guide)

This guide documents the complete case study, schema, and step-by-step solutions for the **Skill Builder Lab & Coding Assessment: Database Foundations**.

---

## 🏛️ Case Study & Schema Overview

A college maintains student records in a relational database table named `students`.
Each record tracks personal and academic details:

| Column Name | SQLite Data Type | Description |
| :--- | :--- | :--- |
| `student_id` | `INTEGER PRIMARY KEY` | Unique student roll / identification number |
| `name` | `TEXT` | Full name of the student |
| `city` | `TEXT` | City of residence |
| `age` | `INTEGER` | Current age in years |
| `marks` | `INTEGER` | Examination score (out of 100) |

### Baseline Sample Data (`students`)

| student_id | name | city | age | marks |
| :--- | :--- | :--- | :--- | :--- |
| 101 | Aman | Delhi | 21 | 85 |
| 102 | Riya | Mumbai | 22 | 92 |
| 103 | Kabir | Pune | 20 | 76 |
| 104 | Neha | Delhi | 23 | 88 |
| 105 | Arjun | Mumbai | 21 | 65 |
| 106 | Sara | Delhi | 22 | 92 |

---

## 📋 The 10 Lab Questions & Complete Solutions

---

### Question 1: Create a Students Table (`CREATE TABLE`)

* **Situation**: You need a new table called `students_test` to store student records with columns for `student_id`, `name`, `city`, `age`, and `marks`, where `student_id` is the primary key.
* **Task**:
  - Table name: `students_test`
  - `student_id INTEGER PRIMARY KEY`
  - `name TEXT`
  - `city TEXT`
  - `age INTEGER`
  - `marks INTEGER`

#### SQL Solution (`q1_sql`):
```sql
CREATE TABLE students_test (
    student_id INTEGER PRIMARY KEY,
    name TEXT,
    city TEXT,
    age INTEGER,
    marks INTEGER
);
```

#### Key Concept:
* `CREATE TABLE table_name (...)` defines a new table structure in the relational schema.
* `PRIMARY KEY` enforces row uniqueness and prevents `NULL` values on `student_id`.

---

### Question 2: Insert Student Records (`INSERT INTO`)

* **Situation**: Add three new student rows into the newly created `students_test` table.
* **Task**: Insert the following 3 records into `students_test`:
  - `(201, 'Meera', 'Delhi', 21, 81)`
  - `(202, 'Rahul', 'Mumbai', 22, 74)`
  - `(203, 'Karan', 'Pune', 20, 89)`

#### SQL Solution (`q2_sql`):
```sql
INSERT INTO students_test (student_id, name, city, age, marks)
VALUES 
    (201, 'Meera', 'Delhi', 21, 81),
    (202, 'Rahul', 'Mumbai', 22, 74),
    (203, 'Karan', 'Pune', 20, 89);
```

#### Expected Output:
Three rows successfully inserted into `students_test`.

---

### Question 3: Display Specific Student Information (`SELECT columns`)

* **Situation**: You need to see only the `name` and `city` of all students from the baseline `students` table.
* **Task**: Write a SQL query to display only the `name` and `city` columns from `students`.

#### SQL Solution (`q3_sql`):
```sql
SELECT name, city
FROM students;
```

#### Expected Output:
| name | city |
| :--- | :--- |
| Aman | Delhi |
| Riya | Mumbai |
| Kabir | Pune |
| Neha | Delhi |
| Arjun | Mumbai |
| Sara | Delhi |

---

### Question 4: Find Students from Delhi (`WHERE` clause)

* **Situation**: You want to see all details of students who live in Delhi.
* **Task**: Write a SQL query to display all columns (`*`) for students whose `city` is `'Delhi'`.

#### SQL Solution (`q4_sql`):
```sql
SELECT *
FROM students
WHERE city = 'Delhi';
```

#### Expected Output:
| student_id | name | city | age | marks |
| :--- | :--- | :--- | :--- | :--- |
| 101 | Aman | Delhi | 21 | 85 |
| 104 | Neha | Delhi | 23 | 88 |
| 106 | Sara | Delhi | 22 | 92 |

---

### Question 5: Multiple Conditions (`AND` operator)

* **Situation**: You need students who scored high marks (`marks > 80`) and are at least 21 years old (`age >= 21`).
* **Task**: Write a SQL query to display `name`, `age`, and `marks` for students where `marks > 80 AND age >= 21`.

#### SQL Solution (`q5_sql`):
```sql
SELECT name, age, marks
FROM students
WHERE marks > 80 AND age >= 21;
```

#### Expected Output:
| name | age | marks |
| :--- | :--- | :--- |
| Aman | 21 | 85 |
| Riya | 22 | 92 |
| Neha | 23 | 88 |
| Sara | 22 | 92 |

---

### Question 6: Students from Selected Cities (`IN` operator)

* **Situation**: List all students who live in either `'Delhi'` or `'Mumbai'`.
* **Task**: Write a SQL query to display all columns (`*`) for students whose `city` is in `('Delhi', 'Mumbai')`.

#### SQL Solution (`q6_sql`):
```sql
SELECT *
FROM students
WHERE city IN ('Delhi', 'Mumbai');
```

#### Expected Output:
| student_id | name | city | age | marks |
| :--- | :--- | :--- | :--- | :--- |
| 101 | Aman | Delhi | 21 | 85 |
| 102 | Riya | Mumbai | 22 | 92 |
| 104 | Neha | Delhi | 23 | 88 |
| 105 | Arjun | Mumbai | 21 | 65 |
| 106 | Sara | Delhi | 22 | 92 |

---

### Question 7: Names Ending with 'a' (`LIKE` operator)

* **Situation**: Find all students whose name ends with the lowercase letter `'a'`.
* **Task**: Write a SQL query to display all columns (`*`) for students whose `name` ends with `'a'`.

#### SQL Solution (`q7_sql`):
```sql
SELECT *
FROM students
WHERE name LIKE '%a';
```

#### Expected Output:
| student_id | name | city | age | marks |
| :--- | :--- | :--- | :--- | :--- |
| 102 | Riya | Mumbai | 22 | 92 |
| 104 | Neha | Delhi | 23 | 88 |
| 106 | Sara | Delhi | 22 | 92 |

---

### Question 8: Marks Between 70 and 90 (`BETWEEN` operator)

* **Situation**: Inspect students performing in the range of 70 to 90 marks (inclusive).
* **Task**: Write a SQL query to display `name` and `marks` where `marks` are between 70 and 90 inclusive.

#### SQL Solution (`q8_sql`):
```sql
SELECT name, marks
FROM students
WHERE marks BETWEEN 70 AND 90;
```

#### Expected Output:
| name | marks |
| :--- | :--- |
| Aman | 85 |
| Kabir | 76 |
| Neha | 88 |

---

### Question 9: Highest Marks (`MAX()` aggregate)

* **Situation**: Find the highest marks attained across all students in the institution.
* **Task**: Write a SQL query to find the maximum marks and name the resulting column `highest_marks`.

#### SQL Solution (`q9_sql`):
```sql
SELECT MAX(marks) AS highest_marks
FROM students;
```

#### Expected Output:
| highest_marks |
| :--- |
| 92 |

---

### Question 10: Count Students by City (`GROUP BY` and `HAVING`)

* **Situation**: Determine how many students reside in each city, keeping only cities with more than 1 student.
* **Task**: Write a SQL query to display `city` and count of students aliased as `number_of_students`. Show only cities with `COUNT(*) > 1`.

#### SQL Solution (`q10_sql`):
```sql
SELECT city, COUNT(*) AS number_of_students
FROM students
GROUP BY city
HAVING COUNT(*) > 1;
```

#### Expected Output:
| city | number_of_students |
| :--- | :--- |
| Delhi | 3 |
| Mumbai | 2 |

---

## 🚀 Quick Reference / Cheat Sheet

```python
# Copy-paste block for Google Colab coding assessment

q1_sql = """
CREATE TABLE students_test (
    student_id INTEGER PRIMARY KEY,
    name TEXT,
    city TEXT,
    age INTEGER,
    marks INTEGER
);
"""

q2_sql = """
INSERT INTO students_test (student_id, name, city, age, marks)
VALUES 
    (201, 'Meera', 'Delhi', 21, 81),
    (202, 'Rahul', 'Mumbai', 22, 74),
    (203, 'Karan', 'Pune', 20, 89);
"""

q3_sql = """
SELECT name, city
FROM students;
"""

q4_sql = """
SELECT *
FROM students
WHERE city = 'Delhi';
"""

q5_sql = """
SELECT name, age, marks
FROM students
WHERE marks > 80 AND age >= 21;
"""

q6_sql = """
SELECT *
FROM students
WHERE city IN ('Delhi', 'Mumbai');
"""

q7_sql = """
SELECT *
FROM students
WHERE name LIKE '%a';
"""

q8_sql = """
SELECT name, marks
FROM students
WHERE marks BETWEEN 70 AND 90;
"""

q9_sql = """
SELECT MAX(marks) AS highest_marks
FROM students;
"""

q10_sql = """
SELECT city, COUNT(*) AS number_of_students
FROM students
GROUP BY city
HAVING COUNT(*) > 1;
"""
```
