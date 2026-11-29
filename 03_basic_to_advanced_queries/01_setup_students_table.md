# Chapter 2 · Advanced SELECT Queries and Data Filtering
## Section 1: Setup — The Canonical `students` Table

> **Module:** SQL & Operational Data Systems  
> **Topic:** Setting up the benchmark dataset for advanced querying, grouping, and aggregations  
> **Structure:** 10 Sections · 5 Activities · ~60 min

---

## 🎯 What We Will Master in This Chapter

By the end of this chapter, you will master writing sophisticated PostgreSQL queries combining every major SQL clause:
* **`SELECT` & `AS` Aliases**
* **`LIMIT`** for pagination
* **`WHERE` Comparison Operators** (`=`, `>`, `<`, `>=`, `<=`, `!=`)
* **Compound Logical Filters** (`AND`, `OR`, `NOT`, `IN`, `BETWEEN`)
* **Pattern Matching & Uniqueness** (`LIKE`, `ILIKE`, `DISTINCT`)
* **Sorting** (`ORDER BY ... ASC / DESC`)
* **Aggregates** (`COUNT()`, `SUM()`, `AVG()`, `MIN()`, `MAX()`, `STRING_AGG()`)
* **Categorical Summaries** (`GROUP BY` and `HAVING`)
* **The Logical Execution Sequence of a Query** (`FROM` ➔ `WHERE` ➔ `GROUP BY` ➔ `HAVING` ➔ `SELECT` ➔ `DISTINCT` ➔ `ORDER BY` ➔ `LIMIT`)

---

## 🗄️ The Benchmark Dataset: `students` Table

Every single query and optimization in this chapter runs on this standardized 6-row table:

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    age INT,
    marks INT
);

INSERT INTO students VALUES 
(101, 'Aman', 'Delhi', 21, 85),
(102, 'Riya', 'Mumbai', 22, 92),
(103, 'Kabir', 'Pune', 20, 76),
(104, 'Neha', 'Delhi', 23, 88),
(105, 'Arjun', 'Mumbai', 21, 65),
(106, 'Sara', 'Delhi', 22, 92);
```

### Table View:
| student_id | name | city | age | marks |
| :---: | :--- | :--- | :---: | :---: |
| **101** | Aman | Delhi | 21 | 85 |
| **102** | Riya | Mumbai | 22 | 92 |
| **103** | Kabir | Pune | 20 | 76 |
| **104** | Neha | Delhi | 23 | 88 |
| **105** | Arjun | Mumbai | 21 | 65 |
| **106** | Sara | Delhi | 22 | 92 |

---

## 🧠 Knowledge Check

### Question:
> **How many students in the table are from Delhi?**  
> - A) 2  
> - B) 3  
> - C) 4  

* **Answer:** **B) 3**  
* **Verification:** Aman (`101`), Neha (`104`), and Sara (`106`) are from Delhi.
