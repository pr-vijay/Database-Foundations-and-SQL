# Chapter 2 · Practical Activities & Final Challenge Questions

> **Module:** SQL & Operational Data Systems  
> **Chapter:** Advanced SELECT Queries and Data Filtering  
> **Status:** ✅ 100% Completed

---

## 🛠️ Solutions to Activities 1 through 5

### Activity 1: Filtering Student Records
```sql
-- 1. Display all students
SELECT * FROM students;

-- 2. Display only selected columns
SELECT name, city, marks FROM students;

-- 3. Students with marks greater than 80
SELECT * FROM students WHERE marks > 80;

-- 4. Students aged 21 or below
SELECT * FROM students WHERE age <= 21;

-- 5. Students from Delhi or Mumbai
SELECT * FROM students WHERE city = 'Delhi' OR city = 'Mumbai';
```

---

### Activity 2: Practice IN, BETWEEN, LIKE, and DISTINCT
```sql
-- 1. Students with IDs 101, 102, or 103
SELECT * FROM students WHERE student_id IN (101, 102, 103);

-- 2. Marks between 80 and 90 (Inclusive)
SELECT * FROM students WHERE marks BETWEEN 80 AND 90;

-- 3. Names starting with 'A'
SELECT * FROM students WHERE name LIKE 'A%';

-- 4. Names containing 'a' (case-sensitive)
SELECT * FROM students WHERE name LIKE '%a%';

-- 5. All unique cities
SELECT DISTINCT city FROM students;
```

---

### Activity 3: Sorting and Aggregate Functions
```sql
-- 1. Sort by marks descending (highest first)
SELECT * FROM students ORDER BY marks DESC;

-- 2. Sort by marks descending, then name ascending
SELECT * FROM students ORDER BY marks DESC, name ASC;

-- 3. Total count of students
SELECT COUNT(*) AS total_students FROM students;

-- 4. Average marks
SELECT AVG(marks) AS average_marks FROM students;

-- 5. Highest marks
SELECT MAX(marks) AS highest_marks FROM students;

-- 6. Lowest marks
SELECT MIN(marks) AS lowest_marks FROM students;

-- 7. Combine all student names into one comma-separated string
SELECT STRING_AGG(name, ', ') AS student_names FROM students;
```

---

### Activity 4: GROUP BY and HAVING
```sql
-- 1. Count of students across each city
SELECT city, COUNT(*) AS total_students
FROM students
GROUP BY city;

-- 2. Average marks across each city
SELECT city, AVG(marks) AS average_marks
FROM students
GROUP BY city;

-- 3. Maximum, minimum, and average marks across each city
SELECT 
    city,
    MAX(marks) AS max_marks,
    MIN(marks) AS min_marks,
    AVG(marks) AS avg_marks
FROM students
GROUP BY city;

-- 4. Cities with more than one student
SELECT city, COUNT(*) AS total_students
FROM students
GROUP BY city
HAVING COUNT(*) > 1;

-- 5. Cities with average marks greater than 80
SELECT city, AVG(marks) AS average_marks
FROM students
GROUP BY city
HAVING AVG(marks) > 80;
```

---

### Activity 5: Combine Multiple SQL Clauses (Master Query)
```sql
SELECT
    city,
    AVG(marks) AS average_marks
FROM students
WHERE age >= 21
GROUP BY city
HAVING AVG(marks) >= 80
ORDER BY average_marks DESC
LIMIT 3;
```

---

## 🏁 Chapter 2 Final Challenge Questions & Verified Answers

### Challenge 1:
> **Question:** Which query returns only the name and marks columns?  
> **Answer:** `SELECT name, marks FROM students;`  
> *Explanation:* Explicitly listing column names after `SELECT` performs vertical projection.

---

### Challenge 2:
> **Question:** Which query returns students from Delhi or Mumbai with marks of at least 85?  
> **Answer:** `SELECT * FROM students WHERE (city = 'Delhi' OR city = 'Mumbai') AND marks >= 85;`  
> *Explanation:* Parentheses ensure the `OR` condition evaluates first before applying `AND`.

---

### Challenge 3:
> **Question:** What does `SELECT DISTINCT city, age FROM students;` return?  
> **Answer:** **Unique combinations of city and age.**  
> *Explanation:* Multi-column `DISTINCT` eliminates duplicates across the combined pair of values.

---

### Challenge 4:
> **Question:** Which query counts the students in each city?  
> **Answer:** `SELECT city, COUNT(*) AS total_students FROM students GROUP BY city;`  
> *Explanation:* Grouping by `city` creates distinct buckets, and `COUNT(*)` counts rows per bucket.

---

### Challenge 5:
> **Question:** In the logical execution order, which clause runs immediately after `GROUP BY`?  
> **Answer:** **`HAVING`**  
> *Explanation:* The logical execution sequence is:  
> `FROM` ➔ `WHERE` ➔ `GROUP BY` ➔ **`HAVING`** ➔ `SELECT` ➔ `DISTINCT` ➔ `ORDER BY` ➔ `LIMIT`.
