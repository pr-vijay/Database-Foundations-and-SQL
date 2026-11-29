# Chapter 2 · Section 2: Fetching Data with SELECT, AS, and LIMIT

> **Module:** SQL & Operational Data Systems  
> **Topic:** Column projection, temporary output aliasing, and result set row capping

---

## 🧭 The Core Retrieval Clauses

Every data reading operation in SQL begins with `SELECT` and `FROM`:

```
SELECT [columns / expressions]
FROM [table_name]
[LIMIT row_count];
```

---

## 1. 🔍 Fetching All Data vs. Specific Columns

### A. All Columns (`*`)
```sql
SELECT * 
FROM students;
```
* The asterisk (`*`) instructs the query engine to fetch every column in the table.

### B. Specific Columns (Projection)
```sql
SELECT student_id, name, city 
FROM students;
```
* **Best Practice:** In production applications, always list specific columns instead of `SELECT *` to reduce network bandwidth, memory consumption, and disk I/O.

---

## 2. 🏷️ Temporary Column Aliases (`AS`)

The `AS` keyword allows you to rename columns in the query output for better readability:

```sql
SELECT
    student_id AS id,
    name AS student_name,
    city AS student_city
FROM students;
```

> ⚠️ **Key Rule:** `AS` changes **only the displayed label** in the returned output. It does **NOT** alter or rename the column in the physical table definition! (To permanently rename a column, you must use DDL: `ALTER TABLE ... RENAME COLUMN`).

---

## 3. 🚦 Restricting Rows (`LIMIT`)

`LIMIT` sets a hard cap on the maximum number of rows returned by the query:

```sql
SELECT student_id, name, city 
FROM students 
LIMIT 3;
```

* **Why it matters:**
  * Essential when exploring large tables with millions of records.
  * Used in web applications for **pagination** (e.g., displaying 10 products per page).
  * Prevents accidental out-of-memory crashes on client applications.

---

## 🧠 Knowledge Check

### Question:
> **What does `SELECT student_id AS id FROM students;` change?**  
> - A) It renames the `student_id` column in the table  
> - B) It displays the `student_id` column under the name `id`  
> - C) It returns only one row  

* **Answer:** **B) It displays the `student_id` column under the name `id`**  
* **Explanation:** Column aliases created with `AS` are temporary output formatting labels; they have zero effect on the actual underlying table schema.
