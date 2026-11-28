# Lesson 1 · Practical Activities & Solutions

> **Module:** Database Management Systems  
> **Chapter 1:** Database Foundations  
> **Topic:** 5 Hands-on Concept Verification Activities

---

## 📝 Activity 1: File Systems vs. Databases
**Scenario:** A school stores data across separate files: `students.csv`, `attendance.csv`, `fees.csv`, `courses.csv`.

* **Problem 1 — Data Redundancy:**  
  The same student details (e.g., student name, contact info) are duplicated across multiple files, consuming unnecessary storage and creating confusion.
* **Problem 2 — Data Inconsistency:**  
  When an update is made in one file (e.g., phone number updated in `students.csv`), it is easily missed in `fees.csv`, leaving the database in a conflicting state.
* **Problem 3 — Difficult Data Access:**  
  Searching, cross-referencing, or generating reports across millions of rows without a structured query engine requires manual scanning or complex custom scripts.
* **Problem 4 — Poor Security:**  
  File systems provide coarse OS-level permissions; it is difficult to restrict sensitive columns (such as fee balances or phone numbers) while granting access to the rest.

---

## 🏷️ Activity 2: Classify Data, Database, and DBMS

| Item | Classification | Reason |
| :--- | :---: | :--- |
| **Student Name: Aman** | **Data** | A raw, isolated value/fact. |
| **PostgreSQL** | **DBMS** | The software engine that creates and manages databases. |
| **Collection of student, course, attendance, and fee records** | **Database** | An organized, structured collection of related data. |
| **Product Price: ₹25,000** | **Data** | A raw numeric attribute value. |
| **MySQL** | **DBMS** | Relational Database Management System software. |
| **Customer Email: aman@gmail.com** | **Data** | A raw text attribute value. |

---

## 🗄️ Activity 3: Identify the Database Type

| Scenario | Most Suitable Database Type | Why |
| :--- | :---: | :--- |
| A school stores students and courses in structured tables. | **Relational Database (RDBMS)** | Data has clear tabular relationships, fixed schemas, and requires referential integrity. |
| A social media application needs to store relationships between users. | **Graph Database** | Highly optimized for traversing connections, friends, and networks (nodes & edges). |
| An application stores flexible JSON-like product data. | **Non-Relational Database (NoSQL)** | Requires schema flexibility where different products have completely different attributes. |
| A large application stores data across multiple servers globally. | **Distributed Database** | Provides fault tolerance, high availability, and geographic data distribution. |

---

## 🔤 Activity 4: Classify Database Languages

| Command | Category | Language Name | Primary Action |
| :--- | :---: | :--- | :--- |
| `CREATE` | **DDL** | Data Definition Language | Defines new database structures/tables. |
| `ALTER` | **DDL** | Data Definition Language | Modifies existing table structures. |
| `INSERT` | **DML** | Data Manipulation Language | Adds new records into tables. |
| `UPDATE` | **DML** | Data Manipulation Language | Modifies existing records in tables. |
| `DELETE` | **DML** | Data Manipulation Language | Removes records from tables. |
| `SELECT` | **DQL** | Data Query Language | Queries and retrieves data from tables. |
| `GRANT` | **DCL** | Data Control Language | Gives access privileges to users/roles. |
| `REVOKE` | **DCL** | Data Control Language | Removes access privileges from users/roles. |
| `COMMIT` | **TCL** | Transaction Control Language | Saves transaction changes permanently. |
| `ROLLBACK` | **TCL** | Transaction Control Language | Reverts/cancels transaction changes. |
| `SAVEPOINT` | **TCL** | Transaction Control Language | Creates an undo checkpoint within a transaction. |

---

## ☁️ Activity 5: Local Database vs. Cloud Database

| Real-World Scenario | Best Choice | Rationale |
| :--- | :---: | :--- |
| A small shop uses one computer to store product and billing information. | **Local Database** | Runs on a single machine, no need for internet connectivity or recurring cloud hosting costs. |
| An online shopping application is accessed by customers from different cities. | **Cloud Database** | Needs high availability, internet access, and automated scaling across geographical regions. |
| A school wants student records to remain strictly inside its own local network. | **Local Database** | Ensures maximum on-premise privacy and local network control without exposing data to the web. |
| A mobile application needs its database to be available to users from different locations. | **Cloud Database** | Mobile users require 24/7 internet connectivity to sync data from anywhere in the world. |
