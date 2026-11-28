# Lesson 2 · Section 4: Structure — DDL Operations in DBeaver & PostgreSQL

> **Module:** Database Management Systems  
> **Chapter 1:** Database Foundations  
> **Lesson 2:** Fundamentals of SQL Commands  
> **Topic:** DDL (Data Definition Language) — Creating and altering database structures

---

## 🏗️ What is DDL?

**Data Definition Language (DDL)** commands define, alter, and manage the **structural blueprints** of database objects (databases, schemas, tables, columns, indexes, and views).

> 💡 **Core Rule:** DDL commands operate on the **structure (schema)**, not on individual data values.

---

## 💻 Opening SQL Editor in DBeaver

1. In DBeaver's left Database Navigator tree, locate your connection (`PostgreSQL` or `Supabase`).
2. **Right-click** on the connection or database.
3. Select **SQL Editor ➔ New SQL Script** (or press `Ctrl + ]` / `F3`).
4. Type your SQL statements and press `Ctrl + Enter` to execute.

---

## 🛠️ The 5 Fundamental DDL Commands

```
                                    DDL COMMANDS
           ┌──────────────┬──────────────┬──────────────┬──────────────┐
           ▼              ▼              ▼              ▼              ▼
       [ CREATE ]     [ ALTER ]      [ RENAME ]    [ TRUNCATE ]     [ DROP ]
       Builds new     Modifies       Changes name   Wipes rows,    Destroys
       objects        structure      of objects     keeps schema   object & rows
```

---

### 1. `CREATE` — Build New Objects
Used to instantiate new databases, schemas, or tables.

```sql
-- 1. Create a database
CREATE DATABASE student_management;

-- 2. Create a table
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);
```

---

### 2. `ALTER` — Modify Existing Table Structures
Used when business requirements change and you need to adjust columns without destroying the table.

```sql
-- A. Add a new column
ALTER TABLE students 
ADD COLUMN email VARCHAR(100);

-- B. Modify an existing column data type or length
ALTER TABLE students 
ALTER COLUMN name TYPE VARCHAR(100);

-- C. Remove a column
ALTER TABLE students 
DROP COLUMN email;
```

---

### 3. `RENAME` — Change Object Names
Used to update table names or column identifiers to match updated naming conventions.

```sql
-- A. Rename a table
ALTER TABLE students 
RENAME TO student_details;

-- B. Rename a column
ALTER TABLE student_details 
RENAME COLUMN city TO location;
```

---

### 4. `TRUNCATE` — Fast Wipe of All Rows
Removes **all records** from a table instantly while **preserving the table structure** for future inserts.

```sql
TRUNCATE TABLE student_details;
```
* **Result:** Table structure remains intact (`student_id`, `name`, `location`). All rows are emptied.

---

### 5. `DROP` — Complete Permanent Destruction
Completely removes the database object and all its data from the disk.

```sql
DROP TABLE student_details;
```
* **Result:** The table ceases to exist in the database. Any query to it will result in `"relation does not exist"`.

---

## ⚖️ Critical Interview Comparison: `TRUNCATE` vs. `DROP` vs. `DELETE`

| Feature | ⚡ `TRUNCATE` | 💥 `DROP` | ✏️ `DELETE` |
| :--- | :--- | :--- | :--- |
| **Language** | **DDL** | **DDL** | **DML** |
| **What It Removes** | All rows/records only. | The entire table & all rows. | Specific rows (filtered by `WHERE`) or all rows. |
| **Table Structure** | **Preserved** (ready for new data). | **Destroyed** (table is gone). | **Preserved**. |
| **Speed** | Extremely fast (resets data pages). | Instantaneous metadata removal. | Slower (scans rows and writes to transaction log). |
| **`WHERE` Clause?** | No (wipes all rows). | No (destroys object). | **Yes** (`WHERE id = 5`). |

---

## 🧠 Knowledge Check

### Question:
> **Which DDL command removes all records from a table but keeps the table structure?**  
> - A) DROP  
> - B) TRUNCATE  
> - C) DELETE  

* **Answer:** **B) TRUNCATE**  
* **Explanation:**  
  * `DROP` is DDL, but it deletes both data **and** table structure.  
  * `DELETE` removes records, but it belongs to **DML**, not DDL.  
  * `TRUNCATE` is the correct **DDL** command that wipes all rows while keeping the structure intact.
