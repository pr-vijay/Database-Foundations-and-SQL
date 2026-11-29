# Chapter 2 · Part 1: Advanced Filtering, Patterns, and Sorting

> **Module:** SQL & Operational Data Systems  
> **Topic:** Sections 4, 5 & 6 — Logical Operators, Pattern Matching, Distinct Values, and Ordering

---

## 1. 🔀 Combining Conditions (AND, OR, NOT, BETWEEN, IN)

| Operator | How It Evaluates | Example |
| :---: | :--- | :--- |
| **`AND`** | Both conditions must be `TRUE`. | `WHERE city = 'Delhi' AND marks >= 85` (Aman, Neha, Sara) |
| **`OR`** | At least one condition must be `TRUE`. | `WHERE city = 'Delhi' OR city = 'Mumbai'` |
| **`NOT`** | Inverts the condition (can also use `<>` or `!=`). | `WHERE NOT city = 'Delhi'` |
| **`BETWEEN`** | Inclusive range ($low \le value \le high$). | `WHERE marks BETWEEN 80 AND 90` (Aman: 85, Neha: 88) |
| **`IN`** | Matches any value in a defined list (cleaner `OR`). | `WHERE student_id IN (101, 102, 103)` |

> 💡 **Best Practice with Parentheses:** Always wrap `OR` inside parentheses when combining with `AND`:  
> `WHERE (city = 'Delhi' OR city = 'Mumbai') AND marks >= 85;`

---

## 2. 🔤 Pattern Matching (`LIKE`, `ILIKE`) & Unique Values (`DISTINCT`)

### Wildcards:
* **`%`**: Matches **zero or more** characters.
* **`_`**: Matches **exactly one** character.

```sql
-- Starts with 'A'
SELECT * FROM students WHERE name LIKE 'A%';

-- Ends with 'a'
SELECT * FROM students WHERE name LIKE '%a';

-- Contains lowercase 'a' (Case-Sensitive in PostgreSQL)
SELECT * FROM students WHERE name LIKE '%a%';
-- Matches: Aman, Riya, Kabir, Neha, Sara (Skips 'Arjun' because 'A' is uppercase!)

-- ILIKE: Case-Insensitive Pattern Matching (PostgreSQL specific)
SELECT * FROM students WHERE name ILIKE 'a%';
-- Matches both Aman and Arjun!

-- Single character wildcard
SELECT * FROM students WHERE name LIKE 'R_y_'; -- Matches 'Riya'
```

### Eliminating Duplicates (`DISTINCT`):
```sql
-- Unique single column values
SELECT DISTINCT city FROM students; -- Returns: Delhi, Mumbai, Pune

-- Unique multi-column combinations
SELECT DISTINCT city, age FROM students;
```

---

## 3. 📶 Sorting Records with `ORDER BY`

* **`ASC` (Ascending):** Lowest to highest (default if omitted).
* **`DESC` (Descending):** Highest to lowest.

```sql
-- Highest marks first
SELECT * FROM students ORDER BY marks DESC;

-- Multi-column sorting (First sort by marks DESC, break ties by name ASC)
SELECT * FROM students 
ORDER BY marks DESC, name ASC;
```
* **Tie-Breaker Rule:** If Riya and Sara both have `92` marks, SQL uses `name ASC` to place `Riya` before `Sara`.
