# Chapter 2 · Part 2: Aggregations, Grouping, and Logical Query Execution

> **Module:** SQL & Operational Data Systems  
> **Topic:** Sections 7, 8, 9 & 10 — Aggregates, GROUP BY, HAVING, and the Full Query Lifecycle

---

## 1. 📊 SQL Aggregate Functions

Aggregate functions process multiple rows and return a **single summary value**:

| Function | What It Calculates | Example Query |
| :---: | :--- | :--- |
| **`COUNT(*)`** | Total number of rows | `SELECT COUNT(*) FROM students;` ➔ `6` |
| **`COUNT(DISTINCT col)`** | Total unique values in a column | `SELECT COUNT(DISTINCT city) FROM students;` ➔ `3` |
| **`SUM(col)`** | Arithmetic sum of numeric column | `SELECT SUM(marks) FROM students;` ➔ `498` |
| **`AVG(col)`** | Arithmetic mean of numeric column | `SELECT AVG(marks) FROM students;` ➔ `83.0` |
| **`MIN(col)`** | Lowest value in column | `SELECT MIN(marks) FROM students;` ➔ `65` (Arjun) |
| **`MAX(col)`** | Highest value in column | `SELECT MAX(marks) FROM students;` ➔ `92` (Riya, Sara) |
| **`STRING_AGG(col, delimiter)`** | Concatenates text values into one string | `SELECT STRING_AGG(name, ', ') FROM students;` |

---

## 2. 👥 Categorical Summaries: `GROUP BY`

`GROUP BY` groups rows that have the same value in specified columns so aggregate functions can be calculated for each individual group:

```sql
SELECT
    city,
    COUNT(*) AS total_students,
    AVG(marks) AS average_marks,
    MAX(marks) AS max_marks,
    MIN(marks) AS min_marks
FROM students
GROUP BY city;
```

> ⚠️ **The Golden Grouping Rule:** Any non-aggregated column appearing in the `SELECT` clause **must** be listed in the `GROUP BY` clause!

---

## 3. ⚖️ `WHERE` vs. `HAVING` (The Critical Difference)

```
                       DATA FLOW & FILTERING SEQUENCE
               ┌─────────────────────────────────────────────┐
               │ 1. FROM students (Fetch physical table)     │
               └──────────────────────┬──────────────────────┘
                                      ▼
               ┌─────────────────────────────────────────────┐
               │ 2. WHERE (Filter individual rows BEFORE     │
               │           groups are created)               │
               └──────────────────────┬──────────────────────┘
                                      ▼
               ┌─────────────────────────────────────────────┐
               │ 3. GROUP BY city (Create row buckets)       │
               └──────────────────────┬──────────────────────┘
                                      ▼
               ┌─────────────────────────────────────────────┐
               │ 4. HAVING (Filter grouped aggregates AFTER  │
               │           groups are formed)                │
               └─────────────────────────────────────────────┘
```

| Feature | `WHERE` | `HAVING` |
| :--- | :--- | :--- |
| **What It Filters** | **Individual rows** | **Grouped categories (Buckets)** |
| **Execution Point** | **Before** `GROUP BY` | **After** `GROUP BY` |
| **Works with Aggregates?** | ❌ **NEVER** (`WHERE AVG(marks) > 80` fails) | ✅ **YES** (`HAVING AVG(marks) > 80`) |

---

## 4. 👑 Putting It All Together: The Full SQL Query

Here is a master query incorporating every single SQL clause:

```sql
SELECT
    city,
    AVG(marks) AS average_marks
FROM students
WHERE age >= 20
GROUP BY city
HAVING AVG(marks) >= 80
ORDER BY average_marks DESC
LIMIT 3;
```

---

## ⚡ The Exact Logical Execution Order of SQL

Although we **write** SQL starting with `SELECT`, the database engine **executes** clauses in a completely different sequence:

| Step | Clause | What the Database Engine Does |
| :-: | :---: | :--- |
| **1** | **`FROM`** | Identifies and loads the source table(s) or joins. |
| **2** | **`WHERE`** | Filters out individual rows that do not meet the criteria. |
| **3** | **`GROUP BY`**| Groups the surviving rows into categorical buckets. |
| **4** | **`HAVING`**| Evaluates group aggregates and filters out entire groups. |
| **5** | **`SELECT`**| Computes expressions, aggregates, and projects final columns. |
| **6** | **`DISTINCT`**| Removes duplicate rows from the projected columns. |
| **7** | **`ORDER BY`**| Sorts the resulting records. |
| **8** | **`LIMIT`** | Restricts the final output to the specified row count. |
