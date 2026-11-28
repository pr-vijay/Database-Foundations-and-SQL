# Lesson 2 · Section 1: Tools — DBeaver & PostgreSQL

> **Module:** Database Management Systems  
> **Chapter 1:** Database Foundations  
> **Lesson 2:** Fundamentals of SQL Commands  
> **Topic:** The Database Engine (PostgreSQL) vs. The Graphical Client (DBeaver)

---

## 🐘 The Architecture: PostgreSQL + DBeaver

A common beginner mistake is confusing the database server with the GUI tool. They work together as two distinct components:

```
+-------------------------------------------------------------+
|                     1. POSTGRESQL (DBMS)                    |
| • The background engine / server daemon                     |
| • Listens on port 5432                                      |
| • Stores and manages physical tables, indexes, and logs     |
| • Enforces ACID transactions and security                   |
+-------------------------------------------------------------+
                              ▲
                              │  (TCP / Network Connection)
                              ▼
+-------------------------------------------------------------+
|                      2. DBEAVER (CLIENT)                    |
| • Universal graphical management tool (Java-based)          |
| • Provides the visual SQL Editor                            |
| • Displays databases, schemas, tables, and records          |
| • Visualizes ER diagrams and table relationships            |
+-------------------------------------------------------------+
                              ▲
                              │  (User Interaction)
                              ▼
+-------------------------------------------------------------+
|                          DEVELOPER                          |
+-------------------------------------------------------------+
```

---

## ⚙️ Standard PostgreSQL Connection Parameters

When configuring a new connection in DBeaver:

| Parameter | Default Value | Meaning |
| :--- | :---: | :--- |
| **Host** | `localhost` | Specifies that PostgreSQL is running on the local machine (`127.0.0.1`). |
| **Port** | `5432` | The standard network port on which the PostgreSQL server listens. *(MySQL uses 3306, Web servers use 80/8080).* |
| **Database** | `postgres` | The initial default administrative database. |
| **Username** | `postgres` | The default superuser / administrator account. |
| **Password** | `your_password` | The password configured during PostgreSQL setup. |

---

## 🗺️ Object Navigation Hierarchy in DBeaver

Once connected, DBeaver displays objects in a structured tree:

```text
PostgreSQL Connection
 └── Databases
      └── postgres (or your database)
           └── Schemas
                └── public
                     ├── Tables          <-- Where your tables live!
                     ├── Views
                     ├── Indexes
                     └── Procedures
```

* **Database:** The high-level container for all data.
* **Schema (`public`):** A logical namespace within a database used to group related tables.
* **Tables:** The actual relational tables containing rows and columns.

---

## 🧠 Knowledge Check

### Question:
> **What is the default PostgreSQL port used in the connection details?**  
> - A) 3306  
> - B) 5432  
> - C) 8080  

* **Answer:** **B) 5432**  
* **Explanation:**
  * `5432` is the globally recognized default port for PostgreSQL.
  * `3306` is the default port for MySQL.
  * `8080` is commonly used for local web servers (Spring Boot, Node.js, Tomcat).
