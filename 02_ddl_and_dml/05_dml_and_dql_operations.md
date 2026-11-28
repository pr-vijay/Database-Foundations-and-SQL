# Lesson 2 · Section 5: Data — DML and DQL Operations in DBeaver

> **Module:** Database Management Systems  
> **Chapter 1:** Database Foundations  
> **Lesson 2:** Fundamentals of SQL Commands  
> **Topic:** DML (Data Manipulation Language) & DQL (Data Query Language) — CRUD Operations

---

## 🧭 DML vs. DQL at a Glance

While DDL builds and alters the table structure, **DML** and **DQL** work directly with the **data records** stored inside those tables:

```
                            WORKING WITH DATA
                  ┌──────────────────┬──────────────────┐
                  ▼                                     ▼
         [ DML: Manipulation ]                 [ DQL: Querying ]
         • INSERT (Add records)                • SELECT (Retrieve records)
         • UPDATE (Modify records)
         • DELETE (Remove records)
```

---

## 1. ➕ `INSERT` — Adding New Records (DML)
Used to insert one or multiple rows into a table.

```sql
INSERT INTO students (student_id, name, city) VALUES
(101, 'Aman', 'Delhi'),
(102, 'Riya', 'Mumbai'),
(103, 'Kabir', 'Pune');
```

---

## 2. 🔍 `SELECT` — Retrieving & Reading Records (DQL)
`SELECT` reads data from the table without modifying the underlying records.

### A. View All Columns & Records
```sql
SELECT * FROM students;
```
*Output:*
```text
student_id | name  | city
-----------+-------+--------
101        | Aman  | Delhi
102        | Riya  | Mumbai
103        | Kabir | Pune
```

### B. View Specific Columns
Projection: Retrieve only the columns required by the application.
```sql
SELECT name, city 
FROM students;
```

### C. Filter Specific Records with `WHERE`
Selection: Retrieve only the rows that satisfy a specific condition.
```sql
SELECT * 
FROM students 
WHERE city = 'Mumbai';
```

---

## 3. ✏️ `UPDATE` — Modifying Existing Data (DML)
Used to change values in existing rows.

> ⚠️ **Critical Best Practice:** Always use a `WHERE` clause with `UPDATE`! Omitting the `WHERE` clause will update **every single row** in the table!

```sql
UPDATE students 
SET city = 'Ahmedabad' 
WHERE student_id = 101;
```

Verify the update:
```sql
SELECT * 
FROM students 
WHERE student_id = 101;
```

---

## 4. 🗑️ `DELETE` — Removing Records (DML)
Used to remove specific rows from a table.

> ⚠️ **Critical Best Practice:** Always include a `WHERE` clause with `DELETE`! Without `WHERE`, **all rows** are deleted!

```sql
DELETE FROM students 
WHERE student_id = 103;
```

Verify the remaining records:
```sql
SELECT * FROM students;
```
*Output:*
```text
student_id | name  | city
-----------+-------+-----------
101        | Aman  | Ahmedabad
102        | Riya  | Mumbai
```

---

## 📌 The CRUD Mapping Rule

Every software application performs **CRUD** operations, which map directly to SQL:

| CRUD Operation | SQL Command | Language Category |
| :--- | :--- | :--- |
| **C**reate | `INSERT` | **DML** |
| **R**ead | `SELECT` | **DQL** |
| **U**pdate | `UPDATE` | **DML** |
| **D**elete | `DELETE` | **DML** |

---

## 🧠 Knowledge Check

### Question:
> **Which command is a DQL command used to retrieve data?**  
> - A) INSERT  
> - B) UPDATE  
> - C) SELECT  

* **Answer:** **C) SELECT**  
* **Explanation:** `SELECT` is the primary command of Data Query Language (DQL). `INSERT` and `UPDATE` are DML commands used to modify data.
