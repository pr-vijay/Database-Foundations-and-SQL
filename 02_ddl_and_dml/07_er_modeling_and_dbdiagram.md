# Lesson 2 · Section 7: Modeling — Entity-Relationship (ER) Modeling & dbdiagram.io

> **Module:** Database Management Systems  
> **Chapter 1:** Database Foundations  
> **Lesson 2:** Fundamentals of SQL Commands  
> **Topic:** Entity-Relationship (ER) Diagrams, Visual Database Modeling, and DBML Syntax

---

## 🗺️ What is an Entity-Relationship (ER) Diagram?

An **ER Diagram** is a visual blueprint that displays how data entities are structured and how tables connect with each other before writing code:

```
  ┌─────────────────────────────────────────────────────────────┐
  │                    ER DIAGRAM MAPPINGS                      │
  ├──────────────────────────────┬──────────────────────────────┤
  │ ER Concept                   │ Relational Equivalent        │
  ├──────────────────────────────┼──────────────────────────────┤
  │ • Entity                     │ Database Table               │
  │ • Attribute                  │ Column / Field               │
  │ • Primary Key                │ [pk] Unique Identifier       │
  │ • Foreign Key                │ Reference to another table   │
  │ • Relationship               │ Lines connecting tables (Ref)│
  └──────────────────────────────┴──────────────────────────────┘
```

---

## 🛠️ Visual Modeling with dbdiagram.io & DBML

**[dbdiagram.io](https://dbdiagram.io)** is an industry-standard, lightweight web tool that turns code into visual ER diagrams automatically using **DBML (Database Markup Language)**.

### How to Use dbdiagram.io:
1. Open **[dbdiagram.io](https://dbdiagram.io)** and start a new diagram.
2. Type your table schema in the left-hand editor using DBML.
3. The visual ER diagram renders live on the right-hand canvas.
4. Define relationships between tables using the `Ref:` syntax (`>` indicates Many-to-One).
5. Drag tables to organize layout, and export as **PNG, PDF, or export directly to PostgreSQL SQL**.

---

## 📝 The Canonical Students, Courses & Enrollments DBML

```dbml
// 1. Students Table (Entity)
Table students {
  student_id int [pk]
  name varchar
  city varchar
}

// 2. Courses Table (Entity)
Table courses {
  course_id varchar [pk]
  course_name varchar
}

// 3. Enrollments Table (Bridge Entity)
Table enrollments {
  enrollment_id int [pk]
  student_id int
  course_id varchar
}

// 4. Relationships (Foreign Key References)
// Many enrollments belong to One student
Ref: enrollments.student_id > students.student_id

// Many enrollments belong to One course
Ref: enrollments.course_id > courses.course_id
```

### Visual Diagram Structure:

```text
       STUDENTS                                      COURSES
   +---------------+                             +---------------+
   | student_id PK |                             | course_id  PK |
   | name          |                             | course_name   |
   | city          |                             +---------------+
   +---------------+                                     ▲
           ▲                                             │
           │ (1 to Many)                                 │ (1 to Many)
           └─────────────────┐         ┌─────────────────┘
                             │         │
                         ENROLLMENTS (Bridge)
                       +-------------------+
                       | enrollment_id  PK |
                       | student_id     FK |
                       | course_id      FK |
                       +-------------------+
```

---

## 🧠 Knowledge Check

### Question:
> **In an ER diagram, what do entities represent?**  
> - A) Database tables  
> - B) Columns inside the tables  
> - C) The connections between tables  

* **Answer:** **A) Database tables**  
* **Explanation:**
  * **Entities** represent the database **tables** (e.g., `students`, `courses`).
  * **Attributes** represent the **columns** inside the tables.
  * **Relationships** represent the **connections** between tables.
