# Lesson 1 · Section 4: The Relational Model — Organizing Data

> **Module:** Database Management Systems  
> **Chapter 1:** Database Foundations  
> **Topic:** Tables, Entities, Rows, Records, Columns, Attributes, and Relationships

---

## 🏛️ The Relational Model: Edgar F. Codd's Foundation

In a relational database, all data is organized into structured 2D grids called **tables (relations)**:

```
+-------------------------------------------------------------------------------+
|                             TABLE = ONE ENTITY                                |
|                              (e.g., students)                                 |
+---------------+---------------------+--------------------+--------------------+
|  student_id   |     first_name      |     last_name      |       email        | <─ COLUMNS = ATTRIBUTES
+---------------+---------------------+--------------------+--------------------+
|       1       |        Vijay        |        P R         | vijay@example.com  | <─ ROW = ONE RECORD
|       2       |        Aarav        |       Sharma       | aarav@example.com  | <─ ROW = ONE RECORD
|       3       |        Sneha        |       Reddy        | sneha@example.com  | <─ ROW = ONE RECORD
+---------------+---------------------+--------------------+--------------------+
```

---

## 🔑 The Three Fundamental Mappings

| Relational Term | Real-World Equivalent | Meaning |
| :--- | :--- | :--- |
| **Table** | **Entity** | A distinct real-world object, concept, or event being tracked (e.g., `students`, `courses`, `orders`). |
| **Row (Tuple)** | **Record** | A single instance or complete entry of that entity (e.g., Vijay's profile). |
| **Column (Field)** | **Attribute** | A specific property, fact, or characteristic describing the entity (e.g., `first_name`, `email`). |

---

## 🔗 The Canonical 3-Table Relationship: Students, Courses & Enrollments

In real-world applications, entities rarely exist in isolation:

1. **`students` Table (Entity 1):** Stores student records (`student_id`, `name`, `email`).
2. **`courses` Table (Entity 2):** Stores course records (`course_id`, `course_code`, `credits`).
3. **`enrollments` Table (Bridge Entity):** Connects students and courses together.
   * *Why a bridge table?* One student can take multiple courses, and one course can have multiple students (Many-to-Many Relationship).
   * The `enrollments` table references `student_id` and `course_id` to link them cleanly without duplicating student or course names!

```
   students                                              courses
+------------+---------+                       +-----------+-------------+
| student_id | name    |                       | course_id | title       |
+------------+---------+                       +-----------+-------------+
|     1      | Vijay   |<---------\ /--------->|    101    | Python & DB |
|     2      | Aarav   |          | |          |    102    | Algorithms  |
+------------+---------+          | |          +-----------+-------------+
                                  | |
                             enrollments
                      +------------+-----------+
                      | student_id | course_id |
                      +------------+-----------+
                      |     1      |    101    |  <-- Vijay taking Python
                      |     1      |    102    |  <-- Vijay taking Algorithms
                      |     2      |    101    |  <-- Aarav taking Python
                      +------------+-----------+
```

---

## 🧠 Knowledge Check

### Question:
> **In a relational table, what does a row represent?**  
> - A) One record  
> - B) One attribute  
> - C) One entity  

* **Answer:** **A) One record**  
* **Explanation:**
  * A **Row** represents **one record** (a single item/person).
  * A **Column** represents **one attribute** (a property of that item).
  * The entire **Table** represents **one entity** (the category/concept).
