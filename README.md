# 🗄️ Database Management Systems
## Chapter 1: Database Foundations

> **Status:** 🟡 In Progress  
> **Structure:** 3 Lessons · 19 Outcomes  
> **Student:** P R Vijay ([@pr-vijay](https://github.com/pr-vijay))  
> **Approach:** Step-by-step conceptual learning, hands-on SQL execution, and Git version control.

---

## 🎯 What We Will Learn & Do Here

This chapter establishes the conceptual, practical, querying, and transaction-management foundations required for all relational database engineering.

### 🗺️ The Learning Journey

```
[Lesson 1: Database Concepts & Design]
          │
          ▼
[Lesson 2: PostgreSQL, DBeaver & SQL Queries]
          │
          ▼
[Lesson 3: Transactions (ACID) & ER Modeling]
```

---

## 📚 Step-by-Step Lessons & Checklist

### 📍 Lesson 1: Introduction to Databases, DBMS, and Database Design
- [ ] Understand why applications use databases instead of file systems (CSV, Excel).
- [ ] Distinguish between: Data, Information, Database, DBMS, and Relational Database (RDBMS).
- [ ] Learn core relational concepts: Tables, Rows (Tuples), Columns (Attributes), and Schemas.
- [ ] Understand key constraints: Primary Keys (PK), Foreign Keys (FK), Unique, and Composite Keys.
- [ ] Database design principles and entity relationships.

---

### ⏳ Lesson 2: Fundamentals of SQL Query with PostgreSQL and DBeaver
- [ ] Understand the role of **PostgreSQL** (the DBMS engine) vs. **DBeaver** (the graphical client).
- [ ] Connecting to PostgreSQL: Host, Port (5432), Database, Username, Password.
- [ ] Navigating databases, schemas, and tables in DBeaver.
- [ ] Using the DBeaver SQL Editor.
- [ ] PostgreSQL Data Types (INTEGER, VARCHAR/TEXT, NUMERIC, TIMESTAMP, BOOLEAN).
- [ ] DDL Commands: `CREATE`, `ALTER`, `RENAME`, `TRUNCATE`, `DROP`.
- [ ] DML & DQL Commands: `INSERT`, `SELECT`, `UPDATE`, `DELETE`.
- [ ] Safe CRUD operations and filtering/sorting (`WHERE`, `ORDER BY`).
- [ ] Creating connected relational tables: `students`, `courses`, and `enrollments`.

---

### ⏳ Lesson 3: Database Transactions & ER Diagrams
- [ ] What is a Database Transaction?
- [ ] The ACID Properties (Atomicity, Consistency, Isolation, Durability).
- [ ] Transaction control commands: `BEGIN`, `COMMIT`, `ROLLBACK`, `SAVEPOINT`.
- [ ] Concurrency awareness (Dirty reads, Non-repeatable reads, Phantom reads).
- [ ] ER Modeling components: Entities, Attributes, Relationships, Cardinality (1:1, 1:N, M:N), and Participation.
- [ ] Translating a real-world business scenario into an ER Diagram.

---

## 📁 Repository Structure

```text
database_foundations/
├── README.md                               <-- You are here (Module roadmap & tracker)
├── 01_rdbms_fundamentals/                  <-- Lesson 1: Concepts, Schemas & Relationships
├── 02_ddl_and_dml/                         <-- Lesson 2: DDL, DML & Safe CRUD
├── 03_basic_to_advanced_queries/           <-- Filtering, Sorting & Aggregations
├── 04_joins_mastery/                       <-- Multi-table Joins
├── 05_window_functions_and_subqueries/     <-- Advanced Analytical SQL
├── 06_python_sql_integration/              <-- Database Query Runner
└── practice_exercises/                     <-- Hands-on exercises & challenges
```

---

## 🏁 How We Will Work Step-by-Step
1. Take **one topic at a time**.
2. Understand the concept clearly.
3. Write and test the corresponding SQL queries.
4. Commit the work to Git so your progress builds steadily.
