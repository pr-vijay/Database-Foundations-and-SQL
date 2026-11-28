# Database Foundations & Relational Database Management Systems 🗄️⚡

> **AlmaBetter Curriculum · Module: Database Management Systems**  
> **Chapter 1: Database Foundations (3 Lessons · 19 Outcomes)**

A structured, practical repository covering foundational to operational relational database engineering, PostgreSQL, DBeaver GUI workflows, SQL DDL/DML/DQL operations, ACID transaction controls, and Entity-Relationship (ER) modeling.

**Author:** P R Vijay ([@pr-vijay](https://github.com/pr-vijay))

---

## 🗺️ Chapter 1 Roadmap & Lessons

```
                                   THE DATA JOURNEY
Understand Data ──► Design Schema ──► PostgreSQL/DBeaver ──► DDL/DML CRUD ──► Transactions (ACID) ──► ER Modeling
```

| Lesson | Focus & Topics | Practical Files & Schema |
| :--- | :--- | :--- |
| **Lesson 1: Introduction to Databases, DBMS & Database Design** | • File Systems vs. Relational Databases<br>• Data vs. Information vs. Database vs. DBMS vs. RDBMS<br>• Relational structures (Tables, Rows, Columns, Schemas)<br>• Keys (Primary, Foreign, Unique, Composite) | 📖 [`01_introduction_and_database_design.md`](01_rdbms_fundamentals/01_introduction_and_database_design.md)<br>💾 [`01_students_courses_enrollments.sql`](01_rdbms_fundamentals/01_students_courses_enrollments.sql) |
| **Lesson 2: Fundamentals of SQL with PostgreSQL & DBeaver** | • PostgreSQL (Server Engine) vs. DBeaver (Client GUI)<br>• Connecting via Host, Port (5432), Database, User<br>• PostgreSQL Data Types<br>• DDL (`CREATE`, `ALTER`, `RENAME`, `TRUNCATE`, `DROP`)<br>• DML & DQL (`INSERT`, `SELECT`, `UPDATE`, `DELETE`)<br>• Safe CRUD operations & Filtering | 💾 [`02_crud_operations.sql`](02_ddl_and_dml/02_crud_operations.sql)<br>💾 [`03_queries_and_aggregations.sql`](03_basic_to_advanced_queries/03_queries_and_aggregations.sql) |
| **Lesson 3: Database Transactions & ER Modeling** | • ACID Properties (Atomicity, Consistency, Isolation, Durability)<br>• Transaction states & TCL (`BEGIN`, `COMMIT`, `ROLLBACK`, `SAVEPOINT`)<br>• Concurrency awareness (Dirty reads, Non-repeatable reads, Phantoms)<br>• ER Modeling: Entities, Attributes, Relationships, Cardinality (1:1, 1:N, M:N) | 💾 [`04_joins_practice.sql`](04_joins_mastery/04_joins_practice.sql)<br>💾 [`05_advanced_analytical_sql.sql`](05_window_functions_and_subqueries/05_advanced_analytical_sql.sql) |

---

## 📚 Included Practice Databases

This repository includes two pre-seeded, ready-to-query relational databases:

### 1. 🎓 Academic System (`academic_system.db`)
Directly reflects the AlmaBetter canonical student enrollment model:
* **`students`**: Student profiles, unique emails, majors, and dates of birth.
* **`courses`**: Course codes (e.g., `CS101`, `DBMS201`), credit hours, departments.
* **`enrollments`**: Bridge table demonstrating **Composite Unique Keys**, Foreign Key constraints (`ON DELETE CASCADE`), enrollment dates, and grades.

### 2. 🛒 Retail E-Commerce (`retail_store.db`)
Enterprise retail model for multi-table joins and analytical queries:
* **`customers`** (10 records: IDs, names, cities, registration dates)
* **`products`** (10 records: categories, pricing, stock levels)
* **`orders`** (10 orders: order statuses, amounts, customer relations)
* **`order_items`** (14 line items: item pricing, quantities, relational integrity)

---

## ⚡ Instant SQL Query Execution (Python & SQLite)

Run SQL queries instantly in your terminal without configuring external database services:

```bash
# Execute analytical query runner against sample databases
python 06_python_sql_integration/query_runner.py
```
