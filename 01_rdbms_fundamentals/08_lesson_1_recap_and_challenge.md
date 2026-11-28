# Lesson 1 · Recap & Final Challenge Questions

> **Module:** Database Management Systems  
> **Chapter 1:** Database Foundations  
> **Lesson 1:** Introduction to Databases, DBMS, and Database Design  
> **Status:** ✅ Completed

---

## 🥜 Databases in a Nutshell (The Lesson in Short)

1. **File Systems vs. Databases:**  
   Files are simple for small data but suffer from **redundancy, inconsistency, poor security, concurrency collisions, weak backup, and lack of relationships**. Databases fix all of these.
2. **Data, Database, DBMS:**  
   * **Data:** Raw facts and values.  
   * **Database:** A structured collection of related data.  
   * **DBMS:** The software that creates, manages, and secures databases (e.g., PostgreSQL, MySQL, SQLite, MongoDB).
3. **Types of Databases:**  
   * **Relational (RDBMS):** Tables with rows & columns.  
   * **Non-Relational (NoSQL):** Flexible document/JSON structures.  
   * **Graph:** Nodes and edges for connected networks.  
   * **Distributed:** Scaled across multiple servers globally.
4. **Relational Model:**  
   * **Tables** = Entities.  
   * **Rows** = Records.  
   * **Columns** = Attributes.  
   * An `enrollments` table connects students and courses.
5. **The Five Database Languages:**  
   * **DDL:** Defines structure (`CREATE`, `ALTER`, `DROP`, `TRUNCATE`).  
   * **DML:** Changes data (`INSERT`, `UPDATE`, `DELETE`).  
   * **DQL:** Retrieves data (`SELECT`).  
   * **DCL:** Controls permissions (`GRANT`, `REVOKE`).  
   * **TCL:** Manages transactions (`COMMIT`, `ROLLBACK`, `SAVEPOINT`).
6. **Local vs. Cloud Databases:**  
   * **Local:** On your own machine or private server; works offline; manual backups.  
   * **Cloud:** On remote infrastructure (AWS, Azure, GCP); provider manages servers; elastic scaling.

---

## 🏁 Lesson Challenge Questions & Solutions

### Challenge 1:
> **Question:** Which file-system problem means the same data is stored in multiple files?  
> - A) Data Redundancy  
> - B) Data Inconsistency  
> - C) No Proper Concurrency Control  
> 
> **Answer:** **A) Data Redundancy**  
> *Explanation:* Data redundancy is the unnecessary duplication of the same data across multiple storage files.

---

### Challenge 2:
> **Question:** Which of these is a database, not a DBMS?  
> - A) SQLite  
> - B) A collection of student, course, attendance, and fee records  
> - C) Oracle Database  
> 
> **Answer:** **B) A collection of student, course, attendance, and fee records**  
> *Explanation:* SQLite and Oracle Database are software systems (DBMS). The organized records themselves make up the database.

---

### Challenge 3:
> **Question:** A social media application needs to store relationships between users. Which database type fits best?  
> - A) Relational Database  
> - B) Distributed Database  
> - C) Graph Database  
> 
> **Answer:** **C) Graph Database**  
> *Explanation:* Graph databases use nodes (people) and edges (friendships/connections) to traverse deep social relationships at high performance.

---

### Challenge 4:
> **Question:** Which DDL command removes all records from a table but keeps the table structure?  
> - A) DROP  
> - B) TRUNCATE  
> - C) DELETE  
> 
> **Answer:** **B) TRUNCATE**  
> *Explanation:*  
> * `DROP` deletes both the records **and** the table structure.  
> * `DELETE` is a DML command that removes rows one by one.  
> * `TRUNCATE` is a DDL command that quickly wipes all rows while preserving the table definition.

---

### Challenge 5:
> **Question:** A school wants student records to remain inside its own local network. Which database is more suitable?  
> - A) Local Database  
> - B) Cloud Database  
> 
> **Answer:** **A) Local Database**  
> *Explanation:* When data must remain strictly on-premise without leaving the organization's private physical boundaries, a local database is ideal.
