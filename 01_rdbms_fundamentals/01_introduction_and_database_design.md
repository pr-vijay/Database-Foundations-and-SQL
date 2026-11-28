# Chapter 1 · Lesson 1: Introduction to Databases, DBMS & Database Design

Welcome to **Database Foundations**! This study guide covers the core concepts of relational database architecture, how databases evolved from simple file storage, and how relational data is structured.

---

## 1. The Core Terminology: From Raw Facts to RDBMS

| Term | What It Is | Real-World Analogy |
| :--- | :--- | :--- |
| **Data** | Raw, unorganized facts, numbers, or symbols without context. | The number `500` or the word `"SUCCESS"`. |
| **Information** | Data processed, organized, or structured to provide meaning. | *"Account #101 received ₹500 at 10:30 AM (Status: SUCCESS)"*. |
| **Database** | An organized, persistent collection of structured data stored digitally. | A digital warehouse or filing cabinet. |
| **DBMS** *(Database Management System)* | The software engine that manages, queries, secures, and controls access to the database. | The warehouse manager controlling who enters, stores, or retrieves goods. |
| **RDBMS** *(Relational DBMS)* | A DBMS that stores data in structured **tables (relations)** linked by **keys** (e.g., PostgreSQL, MySQL, SQLite). | A network of interlinked spreadsheets with strict consistency rules. |

---

## 2. File Systems vs. Relational Databases

Why don't modern production applications just use CSV files or Excel spreadsheets?

| Limitation of File Systems (CSV / Excel) | How an RDBMS Solves It |
| :--- | :--- |
| **Data Redundancy & Inconsistency**<br>The same customer address is duplicated across 10 files. If the address changes, some files remain outdated. | **Normalization & Single Source of Truth**<br>Customer details live in *one* table. Other tables reference the `customer_id`. Update once, reflected everywhere. |
| **No Concurrency Control**<br>If two users write to a file at the exact same millisecond, data gets corrupted or overwritten (Race Conditions). | **Transactions & Locking**<br>ACID transaction engine manages thousands of simultaneous read/write operations safely. |
| **Lack of Data Integrity & Validation**<br>Someone can accidentally type `"FREE"` into a salary column or negative numbers into a price column. | **Constraints**<br>`CHECK(price > 0)`, `NOT NULL`, `UNIQUE`, and `FOREIGN KEY` enforce data rules at the database engine level. |
| **Poor Scalability & Slow Retrieval**<br>To find 1 record in a 10 GB CSV file, the operating system must scan the entire file sequentially ($O(N)$). | **B-Tree Indexing**<br>Indexes locate any record out of millions in milliseconds ($O(\log N)$). |
| **Weak Security & Access Control**<br>Files offer basic OS-level read/write permissions. Anyone with file access can read everything. | **Granular Security**<br>Permissions can be restricted per user, per role, per table, or even per column. |

---

## 3. Relational Concepts & Database Design

An RDBMS is based on the **Relational Model** introduced by Edgar F. Codd:

```
+------------------------------------------------------------------------+
|                                DATABASE                                |
|  +------------------------------------------------------------------+  |
|  |                             SCHEMA                               |  |
|  |  +------------------------------------------------------------+  |  |
|  |  |                    TABLE: students                         |  |  |
|  |  |  +------------+---------------+-------------------------+  |  |  |
|  |  |  | student_id | student_name  | email                   |  |  |  |  <-- Columns (Attributes)
|  |  |  +------------+---------------+-------------------------+  |  |  |
|  |  |  | 1          | P R Vijay     | vijay@example.com       |  |  |  |  <-- Row (Record / Tuple)
|  |  |  | 2          | Priya Patel   | priya@example.com       |  |  |  |
|  |  |  +------------+---------------+-------------------------+  |  |  |
|  |  +------------------------------------------------------------+  |  |
|  +------------------------------------------------------------------+  |
+------------------------------------------------------------------------+
```

* **Table (Relation):** A structured grid of data representing an entity (e.g., `students`, `courses`).
* **Column (Attribute / Field):** A specific property or characteristic of the entity (e.g., `email`, `credits`).
* **Row (Record / Tuple):** A single instance containing values for each attribute.
* **Schema:** The logical blueprint, structure, and collection of tables, views, and constraints within a database.

---

## 4. Keys: The Pillars of Relational Integrity

1. **Primary Key (PK):** A unique, non-null identifier for every row in a table (e.g., `student_id`).
2. **Foreign Key (FK):** A column that references the Primary Key of another table, enforcing relationship validity (referential integrity).
3. **Unique Key:** Ensures all values in a column are distinct, but allows a `NULL` value (e.g., `email`).
4. **Composite Key:** A primary key made up of **two or more columns** combined to uniquely identify a record (e.g., in `enrollments`: `(student_id, course_id)`).

---

## 5. Architectural Roles: PostgreSQL vs. DBeaver

A common beginner confusion is mixing up the database server with the GUI tool:

* **PostgreSQL (The Database Engine / Server):**
  * The actual background service that stores data on disk, optimizes SQL execution plans, enforces ACID transactions, and listens on port `5432`.
  * Has no visual UI of its own.

* **DBeaver (The Universal Client / GUI Tool):**
  * A desktop graphical interface (written in Java) used by developers.
  * Connects to PostgreSQL over a network socket using JDBC (`Host: localhost`, `Port: 5432`, `Username`, `Password`).
  * Provides a SQL Editor, syntax highlighting, ER diagram visualizer, and table inspection browser.
