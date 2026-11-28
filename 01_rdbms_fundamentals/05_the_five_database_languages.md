# Lesson 1 · Section 5: The Five Database Languages

> **Module:** Database Management Systems  
> **Chapter 1:** Database Foundations  
> **Topic:** Classification of SQL commands into DDL, DML, DQL, DCL, and TCL

---

## 🧭 The 5 Database Languages at a Glance

Database languages are standardized sets of SQL commands used to interact with and manage a database system:

```
                            THE 5 DATABASE LANGUAGES
       ┌───────────┬───────────┬───────────┬───────────┬───────────┐
       ▼           ▼           ▼           ▼           ▼
   ┌───────┐   ┌───────┐   ┌───────┐   ┌───────┐   ┌───────┐
   │  DDL  │   │  DML  │   │  DQL  │   │  DCL  │   │  TCL  │
   │Define │   │Modify │   │Query  │   │Control│   │Manage │
   │Struct.│   │ Data  │   │ Data  │   │Access │   │Trans. │
   └───────┘   └───────┘   └───────┘   └───────┘   └───────┘
```

---

## 1. 🏗️ DDL: Data Definition Language
* **Purpose:** Defines, alters, and manages the **structure (schema)** of database objects (tables, indexes, views).
* **Key Characteristic:** Operates on the *table blueprint*, not individual rows.
* **Core Commands:**
  * `CREATE` — Creates a new database object (e.g., `CREATE TABLE students (...)`).
  * `ALTER` — Modifies the structure of an existing table (e.g., adding or dropping a column).
  * `DROP` — Permanently deletes an entire database object and all its data (e.g., `DROP TABLE students;`).
  * `TRUNCATE` — Removes **all records** from a table instantly while **preserving the table structure** for future inserts.

> 💡 **Interview Tip:** `DROP` deletes both the structure and data; `TRUNCATE` deletes all data but keeps the empty structure intact.

---

## 2. ✏️ DML: Data Manipulation Language
* **Purpose:** Used to add, modify, and remove **data stored inside** database tables.
* **Key Characteristic:** Operates on the *content (rows)* of a table.
* **Core Commands:**
  * `INSERT` — Adds new rows/records into a table.
  * `UPDATE` — Modifies existing values in one or more records (usually filtered by `WHERE`).
  * `DELETE` — Removes specific records based on a condition (e.g., `DELETE FROM students WHERE student_id = 5;`).

---

## 3. 🔍 DQL: Data Query Language
* **Purpose:** Used to **retrieve and fetch** data from one or more tables without altering the database state.
* **Core Command:**
  * `SELECT` — Queries columns, filters with `WHERE`, sorts with `ORDER BY`, groups with `GROUP BY`, and joins multiple tables.
  *(Note: In some textbooks, `SELECT` is categorized under DML, but modern standards treat it as its own dedicated query language: DQL).*

---

## 4. 🔒 DCL: Data Control Language
* **Purpose:** Manages **security, access control, and permissions** for users and roles.
* **Core Commands:**
  * `GRANT` — Gives specific privileges (e.g., `SELECT`, `INSERT`) to a user or role.
  * `REVOKE` — Takes back previously granted privileges from a user or role.

---

## 5. 🔄 TCL: Transaction Control Language
* **Purpose:** Manages **transactions** (a sequence of operations treated as a single, indivisible unit of work).
* **Core Commands:**
  * `COMMIT` — Saves all changes made during the current transaction permanently to disk.
  * `ROLLBACK` — Reverts/cancels all changes made during the current transaction if an error occurs.
  * `SAVEPOINT` — Creates an intermediate checkpoint within a transaction that you can roll back to without undoing the entire transaction.

---

## 📌 The Golden Memory Rule
> * **DDL** defines the **structure**  
> * **DML** changes the **data**  
> * **DQL** retrieves the **data**  
> * **DCL** controls the **permissions**  
> * **TCL** manages the **transactions**
