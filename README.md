# 🗄️ Database Management Systems & SQL Engineering
## Interactive Learning Roadmap & Practical Exercises

> **Overall Progress:** 🟢 Chapters 1, 2 & Skill Builder Lab Complete!  
> **Student:** P R Vijay ([@pr-vijay](https://github.com/pr-vijay))  
> **Repository:** [github.com/pr-vijay/Database-Foundations-and-SQL](https://github.com/pr-vijay/Database-Foundations-and-SQL)  
> **Local Engines:** ✅ PostgreSQL (`localhost:5432`) | ✅ DBeaver Community (v26.2.5) | ☁️ Supabase Cloud SQL | 🐍 SQLite3 + Pandas

---

## 🏆 Chapter 1: Database Foundations *(✅ 100% Complete)*
* **Lesson 1: Introduction to Databases, DBMS & Database Design** (6 Sections · 5 Activities · 5 Challenge Questions)
* **Lesson 2: Fundamentals of SQL Commands with PostgreSQL & DBeaver** (7 Sections · 5 Activities · 5 Challenge Questions)
* **Foundational Assessments:** [`practice_exercises/01_foundational_sql_queries_test.sql`](practice_exercises/01_foundational_sql_queries_test.sql)

---

## 🚀 Chapter 2: SQL & Operational Data Systems
### **Advanced SELECT Queries and Data Filtering**
*(10 Sections · 5 Activities · 5 Challenge Questions · 5 Assessment Queries · ✅ 100% COMPLETE)*

- [x] **Section 1: The Sample Table Setup (`students`)**  
  📁 Notes: [`03_basic_to_advanced_queries/01_setup_students_table.md`](03_basic_to_advanced_queries/01_setup_students_table.md)  
  💾 SQL: [`03_basic_to_advanced_queries/01_setup_advanced_students_table.sql`](03_basic_to_advanced_queries/01_setup_advanced_students_table.sql)

- [x] **Section 2: SELECT & Aliases (Fetching data, AS, LIMIT)**  
  📁 Notes: [`03_basic_to_advanced_queries/02_select_aliases_and_limit.md`](03_basic_to_advanced_queries/02_select_aliases_and_limit.md)  
  💾 SQL: [`03_basic_to_advanced_queries/02_select_aliases_limit_practice.sql`](03_basic_to_advanced_queries/02_select_aliases_limit_practice.sql)

- [x] **Section 3: WHERE & Operators (Filtering rows: =, >, <, >=, <=, !=)**  
  📁 Notes: [`03_basic_to_advanced_queries/03_where_and_comparison_operators.md`](03_basic_to_advanced_queries/03_where_and_comparison_operators.md)  
  💾 SQL: [`03_basic_to_advanced_queries/03_where_operators_practice.sql`](03_basic_to_advanced_queries/03_where_operators_practice.sql)

- [x] **Sections 4, 5 & 6: Advanced Filtering, Patterns & Sorting**  
  *Covered: Compound logic (AND, OR, NOT, BETWEEN, IN), Pattern matching (LIKE, ILIKE, %, _), Uniqueness (DISTINCT), and Ordering (ORDER BY ASC/DESC, multi-column tie-breakers).*  
  📁 Notes: [`03_basic_to_advanced_queries/04_advanced_filtering_and_sorting.md`](03_basic_to_advanced_queries/04_advanced_filtering_and_sorting.md)

- [x] **Sections 7, 8, 9 & 10: Aggregates, Grouping & Full Execution Lifecycle**  
  *Covered: Aggregates (COUNT, SUM, AVG, MIN, MAX, STRING_AGG), GROUP BY, HAVING, WHERE vs. HAVING comparison, and the 8-step Logical Execution Order (FROM → WHERE → GROUP BY → HAVING → SELECT → DISTINCT → ORDER BY → LIMIT).*  
  📁 Notes: [`03_basic_to_advanced_queries/05_aggregations_and_grouping.md`](03_basic_to_advanced_queries/05_aggregations_and_grouping.md)

- [x] **Activities 1 to 5 (Full Query Mastery)**  
  📁 Solutions: [`03_basic_to_advanced_queries/06_chapter_2_activities_and_challenge.md`](03_basic_to_advanced_queries/06_chapter_2_activities_and_challenge.md)

- [x] **Chapter 2 Master Script:**  
  💾 SQL: [`03_basic_to_advanced_queries/07_all_advanced_queries_master.sql`](03_basic_to_advanced_queries/07_all_advanced_queries_master.sql)

- [x] **Chapter 2 Assessment Test (5 Platform Questions):**  
  💾 SQL: [`practice_exercises/02_advanced_select_assessment_test.sql`](practice_exercises/02_advanced_select_assessment_test.sql)

---

## 🧪 Skill Builder Lab: Database Foundations
### **10 Progressive Lab Questions & Coding Assessment (100% Solved & Verified)**
📁 Lab Guide & Colab Cheatsheet: [`skill_builder_lab/01_database_foundations_lab_guide.md`](skill_builder_lab/01_database_foundations_lab_guide.md)  
💾 Executable SQL Master Script: [`skill_builder_lab/database_foundations_lab.sql`](skill_builder_lab/database_foundations_lab.sql)  
🐍 Python Local Test Suite: [`skill_builder_lab/run_lab_assessment.py`](skill_builder_lab/run_lab_assessment.py)

| Q# | Topic / Clause | Question Focus | SQL Variable | Status |
| :---: | :--- | :--- | :---: | :---: |
| **Q1** | `CREATE TABLE` | Create `students_test` with constraints & data types | `q1_sql` | ✅ Verified |
| **Q2** | `INSERT INTO` | Insert 3 rows into `students_test` | `q2_sql` | ✅ Verified |
| **Q3** | `SELECT columns` | Display specific columns (`name`, `city`) | `q3_sql` | ✅ Verified |
| **Q4** | `WHERE clause` | Filter students by city (`city = 'Delhi'`) | `q4_sql` | ✅ Verified |
| **Q5** | `AND operator` | Multiple conditions (`marks > 80 AND age >= 21`) | `q5_sql` | ✅ Verified |
| **Q6** | `IN operator` | Value list matching (`city IN ('Delhi', 'Mumbai')`) | `q6_sql` | ✅ Verified |
| **Q7** | `LIKE operator` | Pattern matching trailing character (`name LIKE '%a'`) | `q7_sql` | ✅ Verified |
| **Q8** | `BETWEEN operator` | Inclusive range filtering (`marks BETWEEN 70 AND 90`) | `q8_sql` | ✅ Verified |
| **Q9** | `MAX() aggregate` | Aggregate maximum score with alias (`MAX(marks) AS highest_marks`) | `q9_sql` | ✅ Verified |
| **Q10** | `GROUP BY & HAVING`| Group count and post-aggregate filter (`COUNT(*) > 1`) | `q10_sql` | ✅ Verified |

To run the local test suite and verify all 10 questions:
```bash
python skill_builder_lab/run_lab_assessment.py
```

---

## 🔗 Chapter 3: SQL & Operational Data Systems
### **Lesson 1: Dealing With Multiple Tables** *(✅ 100% Complete)*
> *9 Sections · ~55 min · 5 Activities*

Covers: normalization, subqueries (scalar, multi-row, derived table, SELECT-inline), and all JOIN types.

| File | Purpose |
| :--- | :--- |
| 📁 [`04_joins_mastery/01_dealing_with_multiple_tables.md`](04_joins_mastery/01_dealing_with_multiple_tables.md) | Full lesson notes: 9 sections, all concepts, cheatsheet |
| 💾 [`04_joins_mastery/02_multiple_tables_practice.sql`](04_joins_mastery/02_multiple_tables_practice.sql) | All SQL from the lesson: schema, subqueries, every JOIN type |
| 🐍 [`04_joins_mastery/run_lesson1_tests.py`](04_joins_mastery/run_lesson1_tests.py) | Python test runner — 16/16 tests verified |

**Topics covered:**

| # | Section | Key Concept |
| :---: | :--- | :--- |
| 1 | Why many tables | Redundancy, inconsistency, update/deletion problems |
| 2 | Normalization | One entity per table, linked by Foreign Keys |
| 3 | Subqueries | Inner query feeds result to outer query |
| 4 | Subquery placement | In `WHERE`, `FROM` (derived table), `SELECT` (scalar) |
| 5 | `INNER JOIN` | Only matching rows; Neha excluded |
| 6 | `LEFT`, `RIGHT`, `FULL OUTER`, `CROSS JOIN` | Outer JOINs + Cartesian product |
| 7 | `SELF JOIN` + 3-table JOIN | Hierarchical relationships + chained joins |
| 8 | Execution order | `FROM → JOIN → ON → WHERE → SELECT → ORDER BY` |
| 9 | Anti-Join + choosing JOINs | `LEFT JOIN + IS NULL` to find unmatched rows |

```bash
python 04_joins_mastery/run_lesson1_tests.py
# 📊 RESULTS: 16 / 16 PASSED (100%)
```

---

## 📚 Next Up: Lesson 2 — Advanced Joins
- `CROSS JOIN`, `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `FULL OUTER JOIN`, Self Joins
- Deeper join strategies, complex multi-table patterns

---

## 📁 Repository Structure
* 📁 `01_rdbms_fundamentals/` — Chapter 1 Lesson 1 notes, schemas, activities
* 📁 `02_ddl_and_dml/` — Chapter 1 Lesson 2 notes, DDL/DML scripts, DBML model
* 📁 `03_basic_to_advanced_queries/` — Chapter 2 Advanced SQL notes, queries, solutions
* 📁 `skill_builder_lab/` — Skill Builder Lab: Database Foundations (10 Questions + Guide + Python Runner)
* 📁 `practice_exercises/` — All assessment query solutions (Sets 1 & 2)
* 🗄️ `academic_system.db` — Live SQLite database pre-seeded with all practice tables
