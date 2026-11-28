# Lesson 2 · Section 2: Cloud SQL — Using Supabase for Cloud PostgreSQL

> **Module:** Database Management Systems  
> **Chapter 1:** Database Foundations  
> **Lesson 2:** Fundamentals of SQL Commands  
> **Topic:** Cloud PostgreSQL with Supabase & Connecting to DBeaver

---

## ☁️ What is Supabase?

**Supabase** is a modern cloud-based backend platform built directly on top of **PostgreSQL**. It allows developers to create tables, store data, execute SQL queries, and manage databases directly through a web browser with **zero local installation**.

### 🌟 Key Benefits:
* **True PostgreSQL:** You write standard, production-ready PostgreSQL queries.
* **Browser SQL Editor:** Write and run queries instantly without installing desktop software.
* **External Connectivity:** Connect to desktop tools like **DBeaver**, Python scripts, and backend servers.
* **CSV Import:** Easily upload spreadsheets directly into relational database tables.
* **Free Learning Tier:** Generous free tier ideal for practice and project prototyping.

---

## 🛠️ Canonical Practice SQL: `students` Table

Here are the standard SQL commands executed in the Supabase SQL Editor:

### Step 1: Create Table
```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    course VARCHAR(50),
    marks INT
);
```

### Step 2: Insert Sample Data
```sql
INSERT INTO students (student_id, student_name, course, marks) VALUES
(1, 'Rahul', 'Data Science', 85),
(2, 'Priya', 'Web Development', 92),
(3, 'Aman', 'Data Analytics', 78),
(4, 'Sneha', 'Data Science', 88),
(5, 'Rohit', 'Web Development', 74);
```

### Step 3: Retrieve Stored Records
```sql
SELECT * FROM students;
```

---

## 🔌 Connecting Supabase to DBeaver Desktop

You can manage your cloud Supabase database from your newly installed local DBeaver:

```text
       Supabase Cloud (Remote DB)
                  ▲
                  │  (SSL Encrypted Connection)
                  ▼
       DBeaver on Your Laptop (GUI Client)
```

### Connection Configuration in DBeaver:
* **Host:** `db.<project-ref>.supabase.co` *(provided in Supabase Dashboard -> Connect)*
* **Port:** `5432` *(or `6543` for connection pooler)*
* **Database:** `postgres`
* **Username:** `postgres`
* **Password:** *Your Supabase project database password*
* **SSL:** Enabled *(Required by Supabase)*

---

## ⚖️ Supabase vs. Local PostgreSQL + DBeaver

| Feature | ☁️ Supabase (Cloud SQL) | 🖥️ Local PostgreSQL + DBeaver |
| :--- | :--- | :--- |
| **Installation** | No local installation required. | Requires local PostgreSQL & DBeaver installed. |
| **Location** | Hosted on remote cloud infrastructure. | Stored on your local machine (`localhost`). |
| **SQL Interface** | Browser SQL Editor + external tools. | DBeaver desktop SQL Editor. |
| **Internet Access** | Required for all database operations. | Works 100% offline without internet. |
| **Remote Sharing** | Built-in team access & sharing. | Requires port-forwarding or private network setup. |
| **Best For** | Fast prototyping, cloud apps, collaboration. | Offline practice, deep local DB administration. |

---

## 🧠 Knowledge Check

### Question:
> **What does Supabase provide?**  
> - A) A local PostgreSQL installation with DBeaver  
> - B) A cloud-based backend platform with a PostgreSQL database and a browser SQL Editor  
> - C) A tool only for drawing ER diagrams  

* **Answer:** **B) A cloud-based backend platform with a PostgreSQL database and a browser SQL Editor**  
* **Explanation:** Supabase is a cloud platform that gives you an instantly provisioned PostgreSQL instance with a web UI and browser SQL Editor.
