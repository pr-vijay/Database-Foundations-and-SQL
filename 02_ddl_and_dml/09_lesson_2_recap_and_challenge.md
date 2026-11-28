# Lesson 2 · Recap & Final Challenge Questions

> **Module:** Database Management Systems  
> **Chapter 1:** Database Foundations  
> **Lesson 2:** Fundamentals of SQL Commands  
> **Status:** ✅ Completed

---

## 📌 Fundamentals of SQL Commands in a Nutshell (The Lesson in Short)

1. **DBeaver & PostgreSQL:**  
   PostgreSQL stores and manages data on disk; DBeaver is the universal graphical tool to connect to it (`localhost:5432`), inspect objects, and execute SQL.
2. **Supabase (Cloud SQL):**  
   A cloud-based backend platform providing hosted PostgreSQL with a browser SQL Editor; can also be connected to local DBeaver over SSL.
3. **Data Types:**  
   Define what values a column can hold (`INT`, `VARCHAR`, `TEXT`, `DATE`, `BOOLEAN`); choosing properly stores data accurately, saves disk/RAM, improves performance, and prevents invalid inputs.
4. **DDL Commands (Structure):**  
   `CREATE`, `ALTER`, `RENAME`, `TRUNCATE`, `DROP` — create and modify database object blueprints.
5. **DML & DQL Commands (Data):**  
   `INSERT`, `UPDATE`, `DELETE` modify stored rows; `SELECT` retrieves and queries data.
6. **Relational Keys:**  
   * **Primary Key:** Uniquely identifies a row (non-null, unique).  
   * **Foreign Key:** Points to a PK in another table to connect them.  
   * **Unique Key:** Blocks duplicates (can allow null).  
   * **Composite Key:** Uses two or more columns together as a PK.
7. **ER Diagrams & DBML:**  
   Visual maps of tables (entities), columns (attributes), and connections (relationships); [dbdiagram.io](https://dbdiagram.io) builds them directly from DBML code.

---

## 🏁 Lesson 2 Challenge Questions & Solutions

### Challenge 1:
> **Question:** Which command removes all records but keeps the table structure?  
> - A) DROP  
> - B) TRUNCATE  
> - C) ALTER  
> 
> **Answer:** **B) TRUNCATE**  
> *Explanation:* `TRUNCATE` is a fast DDL command that resets/empties all table rows while keeping the schema structure intact.

---

### Challenge 2:
> **Question:** Which command is a DQL command used to retrieve data?  
> - A) INSERT  
> - B) UPDATE  
> - C) SELECT  
> 
> **Answer:** **C) SELECT**  
> *Explanation:* `SELECT` is the primary command of Data Query Language (DQL). `INSERT` and `UPDATE` are DML commands.

---

### Challenge 3:
> **Question:** What does a foreign key do?  
> - A) Uniquely identifies each record in its own table  
> - B) Refers to the primary key of another table and connects the two tables  
> - C) Ensures that duplicate values are not allowed in a column  
> 
> **Answer:** **B) Refers to the primary key of another table and connects the two tables**  
> *Explanation:* Foreign keys create links between tables by referencing the primary key of the parent table.

---

### Challenge 4:
> **Question:** In an ER diagram, what do entities represent?  
> - A) Database tables  
> - B) Columns inside the tables  
> - C) The connections between tables  
> 
> **Answer:** **A) Database tables**  
> *Explanation:* Entities correspond to database tables; attributes correspond to columns; lines connecting tables represent relationships.

---

### Challenge 5:
> **Question:** What is the default PostgreSQL port used in the connection details?  
> - A) 3306  
> - B) 5432  
> - C) 8080  
> 
> **Answer:** **B) 5432**  
> *Explanation:* PostgreSQL listens on default port `5432` (`3306` is for MySQL, `8080` is for web servers).
