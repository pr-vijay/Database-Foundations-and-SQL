# Chapter 2 · Section 3: Filtering Rows with WHERE and Comparison Operators

> **Module:** SQL & Operational Data Systems  
> **Topic:** Row-level filtering with standard SQL comparison operators

---

## 🎯 The Purpose of `WHERE`

While `SELECT` decides which **columns** to show, `WHERE` decides which **rows** qualify to be returned:

```
+---------------+---------------+---------------------------------------+
|  Clause       |  Operates On  |  Function                             |
+---------------+---------------+---------------------------------------+
|  SELECT       |  Columns      |  Vertical filtering (Projection)      |
|  WHERE        |  Rows         |  Horizontal filtering (Selection)     |
+---------------+---------------+---------------------------------------+
```

---

## 🧮 Comparison Operators in SQL

| Operator | Meaning | Example Query | Returned Records |
| :---: | :--- | :--- | :--- |
| `=` | Equal to | `WHERE student_id = 102` | Riya |
| `<>` or `!=` | Not equal to | `WHERE city != 'Delhi'` | Riya (Mumbai), Kabir (Pune), Arjun (Mumbai) |
| `>` | Strictly greater than | `WHERE marks > 80` | Aman (85), Riya (92), Neha (88), Sara (92) |
| `<` | Strictly less than | `WHERE age < 22` | Kabir (20), Aman (21), Arjun (21) |
| `>=` | Greater than or equal to | `WHERE marks >= 85` | Aman (85), Riya (92), Neha (88), Sara (92) |
| `<=` | Less than or equal to | `WHERE age <= 21` | Kabir (20), Aman (21), Arjun (21) |

---

## 🛠️ Hands-on Code Examples

### 1. Filtering by Exact Match (`=`)
```sql
SELECT student_id, name, city
FROM students
WHERE student_id = 102;
```

### 2. Greater Than (`>`)
```sql
SELECT *
FROM students
WHERE marks > 80;
```

### 3. Greater Than or Equal To (`>=`)
```sql
SELECT *
FROM students
WHERE marks >= 85;
```

### 4. Less Than (`<`)
```sql
SELECT *
FROM students
WHERE age < 22;
```

### 5. Less Than or Equal To (`<=`)
```sql
SELECT *
FROM students
WHERE age <= 21;
```

---

## 🧠 Knowledge Check

### Question:
> **Which rows does `SELECT * FROM students WHERE marks >= 85;` return?**  
> - A) Only Riya and Sara (92 each)  
> - B) Aman, Riya, Neha, and Sara  
> - C) All six students  

* **Answer:** **B) Aman, Riya, Neha, and Sara**  
* **Verification:**  
  * Aman (85) ➔ $85 \ge 85$ (True)  
  * Riya (92) ➔ $92 \ge 85$ (True)  
  * Kabir (76) ➔ $76 \ge 85$ (False)  
  * Neha (88) ➔ $88 \ge 85$ (True)  
  * Arjun (65) ➔ $65 \ge 85$ (False)  
  * Sara (92) ➔ $92 \ge 85$ (True)
