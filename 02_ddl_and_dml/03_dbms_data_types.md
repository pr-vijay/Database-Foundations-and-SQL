# Lesson 2 · Section 3: Columns — Data Types in DBMS

> **Module:** Database Management Systems  
> **Chapter 1:** Database Foundations  
> **Lesson 2:** Fundamentals of SQL Commands  
> **Topic:** The role, categories, and importance of selecting appropriate column data types

---

## 🎯 What is a Data Type?

A **data type** defines what kind of value can be stored in a specific column of a database table (e.g., numbers, text strings, calendar dates, or booleans).

---

## 🌟 The 4 Key Benefits of Choosing the Right Data Type

Selecting the proper data type is a fundamental rule of database design:

| Benefit | Why It Matters | Real-World Example |
| :--- | :--- | :--- |
| **1. Store Data Correctly** | Guarantees data matches real-world format and semantics. | Storing a birthdate as `DATE` allows date arithmetic (e.g., calculating age), which wouldn't work if stored as plain text. |
| **2. Save Storage Space** | Prevents disk and RAM waste by allocating only the memory needed. | Storing a percentage (0–100) in `SMALLINT` (2 bytes) instead of `BIGINT` (8 bytes) saves 75% memory per row across millions of records. |
| **3. Improve Performance** | Smaller, properly typed columns fit more rows into cache and index faster. | Numerical comparisons (`WHERE age > 18`) are drastically faster than string comparisons (`WHERE age > '18'`). |
| **4. Prevent Invalid Values** | The database engine rejects corrupt, illegal, or malformed inputs at the gate. | If someone tries to enter `"Twenty"` into an `INT` column, the DBMS throws an error and protects data integrity. |

---

## 📊 Common PostgreSQL / DBMS Data Types

```
                               DBMS DATA TYPES
               ┌───────────────────────┼───────────────────────┐
               ▼                       ▼                       ▼
          [ Numeric ]             [ String ]             [ Date/Time ]
          • INT / INTEGER         • VARCHAR(n)           • DATE
          • BIGINT                • TEXT                 • TIME
          • NUMERIC / DECIMAL     • CHAR(n)              • TIMESTAMP
          • REAL / FLOAT                                 • BOOLEAN
```

### 1. Numeric Types
* **`INTEGER` / `INT`:** Standard 4-byte whole numbers ($-2.14 \times 10^9$ to $+2.14 \times 10^9$).
* **`BIGINT`:** 8-byte integers for massive numbers (e.g., global transaction IDs).
* **`NUMERIC(precision, scale)` / `DECIMAL`:** Exact fixed-point numbers for money/currency (e.g., `NUMERIC(10, 2)` for ₹99,999,999.99).
* **`REAL` / `DOUBLE PRECISION`:** Floating-point numbers for scientific measurements.

### 2. Character & String Types
* **`VARCHAR(n)`:** Variable-length text up to `n` characters (e.g., `VARCHAR(100)` for email or name). Efficient because it only stores the actual letters typed.
* **`TEXT`:** Variable-length string with no hard limit (great for product descriptions, bios, blog posts).
* **`CHAR(n)`:** Fixed-length string (padded with spaces if shorter; e.g., `CHAR(2)` for country codes like `'IN'`, `'US'`).

### 3. Date & Time Types
* **`DATE`:** Stores year, month, and day (`YYYY-MM-DD`).
* **`TIME`:** Stores time of day (`HH:MI:SS`).
* **`TIMESTAMP`:** Stores both date and time (often with timezone: `TIMESTAMPTZ`).

### 4. Logical Types
* **`BOOLEAN`:** Stores `TRUE`, `FALSE`, or `NULL` (e.g., `is_active`, `is_verified`).

---

## 🧠 Knowledge Check

### Question:
> **Why should you choose the correct data type for a column?**  
> - A) It stores data correctly, saves storage space, improves performance, and prevents invalid values  
> - B) It makes DBeaver run faster  
> - C) It is required by Supabase only  

* **Answer:** **A) It stores data correctly, saves storage space, improves performance, and prevents invalid values**  
* **Explanation:** These are the four foundational engineering benefits of proper database typing. Data typing is enforced by the DBMS engine itself, regardless of the GUI tool (DBeaver) or hosting platform (Supabase).
