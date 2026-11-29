# 🗄️ Database Management Systems & SQL Engineering
## Interactive Learning Roadmap & Practical Exercises

> **Overall Progress:** 🟢 Chapters 1 & 2 Complete!  
> **Student:** P R Vijay ([@pr-vijay](https://github.com/pr-vijay))  
> **Repository:** [github.com/pr-vijay/Database-Foundations-and-SQL](https://github.com/pr-vijay/Database-Foundations-and-SQL)  
> **Local Engines:** ✅ PostgreSQL (`localhost:5432`) | ✅ DBeaver Community (v26.2.5) | ☁️ Supabase Cloud SQL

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

## 📚 Next Up: Joins Mastery & Operational Queries
- Multi-table relationships
- `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `FULL OUTER JOIN`
- Common Table Expressions (CTEs) & Subqueries

---

## 📁 Workspace Files
* 📁 `01_rdbms_fundamentals/` — Chapter 1 Lesson 1 notes, schemas, activities
* 📁 `02_ddl_and_dml/` — Chapter 1 Lesson 2 notes, DDL/DML scripts, DBML model
* 📁 `03_basic_to_advanced_queries/` — Chapter 2 Advanced SQL notes, queries, solutions
* 📁 `practice_exercises/` — All assessment query solutions (Sets 1 & 2)
* 🗄️ `academic_system.db` — Live SQLite database pre-seeded with all practice tables
