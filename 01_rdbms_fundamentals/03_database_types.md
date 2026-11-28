# Lesson 1 · Section 3: Common Types of Databases

> **Module:** Database Management Systems  
> **Chapter 1:** Database Foundations  
> **Topic:** Classification of databases based on storage models and architecture

---

## 🏗️ The 4 Common Types of Databases

Databases are categorized based on how they structure, store, and manage data:

```
                              TYPES OF DATABASES
                 ┌────────────────────┬────────────────────┐
                 ▼                    ▼                    ▼                    ▼
        ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐
        │   Relational    │  │ Non-Relational  │  │      Graph      │  │   Distributed   │
        │    (RDBMS)      │  │     (NoSQL)     │  │    Databases    │  │    Databases    │
        └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘
```

---

## 1. 📊 Relational Database (RDBMS)
* **How It Stores Data:** In structured **tables** containing rows (records) and columns (attributes), connected by **keys** (Primary and Foreign Keys).
* **Key Characteristic:** Strict schema, high data integrity, full ACID compliance, and queried using standard **SQL**.
* **Examples:** PostgreSQL, MySQL, SQLite, Oracle Database, SQL Server.
* **Best For:** Financial systems, e-commerce orders, banking, user accounts, and enterprise ERPs.

---

## 2. 📄 Non-Relational Database (NoSQL)
* **How It Stores Data:** In flexible, schema-less formats such as **documents (JSON/BSON)**, **key-value pairs**, wide-column stores, or caches.
* **Key Characteristic:** Highly adaptable schemas that can change dynamically without altering table definitions.
* **Examples:** MongoDB (document), Redis (key-value cache), Apache Cassandra (wide-column).
* **Best For:** Unstructured/semi-structured data, real-time messaging, fast caching, rapid prototyping, and sensor logs.

---

## 3. 🕸️ Graph Database
* **How It Stores Data:** Uses **nodes** (entities/objects) and **edges** (relationships/connections between nodes) with properties.
* **Key Characteristic:** Designed specifically to traverse complex, highly-connected relationships at lightning speed.
* **Examples:** Neo4j, Amazon Neptune.
* **Best For:** Social networks (friends of friends), recommendation engines ("people who bought X also bought Y"), fraud detection networks, and knowledge graphs.

---

## 4. 🌐 Distributed Database
* **How It Stores Data:** Data is split and stored across multiple physical locations, servers, or cloud data centers connected via a network.
* **Key Characteristic:** High availability, fault tolerance (if one server dies, data is served from another), horizontal scaling across the globe.
* **Examples:** Google Cloud Spanner, CockroachDB, Apache Cassandra.
* **Best For:** Global banking systems, planetary-scale cloud applications, high-availability microservices.

---

## ⚠️ Important Distinction: Spreadsheets vs. Databases
* **"Spreadsheet Database"** is a misconception.
* Software like Microsoft Excel or Google Sheets is **file-based storage**, not an enterprise database system.
* Spreadsheets lack ACID transaction guarantees, automated concurrency control, and referential relational integrity.

---

## 🧠 Knowledge Check

### Question:
> **Which of these is NOT one of the common database types listed in the lesson?**  
> - A) Graph Database  
> - B) Distributed Database  
> - C) Spreadsheet Database  

* **Answer:** **C) Spreadsheet Database**  
* **Explanation:** Spreadsheets are file-based storage tools, not recognized database types. The four primary modern database types are **Relational, Non-Relational (NoSQL), Graph, and Distributed**.
