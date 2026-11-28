# Database Foundations & SQL Mastery 🗄️⚡

A structured, hands-on repository covering foundational to advanced relational database engineering, SQL query optimization, data modeling, and Python database connectivity.

Author: **P.R. Vijay** ([@pr-vijay](https://github.com/pr-vijay))

---

## 🏗️ Learning Roadmap & Modules

| Module | Core Concepts | Files |
| :--- | :--- | :--- |
| **01. RDBMS Fundamentals** | Relational model, Keys (PK, FK, Composite), ACID properties, Constraints | [`01_schema_and_keys.sql`](01_rdbms_fundamentals/01_schema_and_keys.sql) |
| **02. DDL & DML** | Schema creation, Alteration, CRUD queries (`INSERT`, `SELECT`, `UPDATE`, `DELETE`) | [`02_crud_operations.sql`](02_ddl_and_dml/02_crud_operations.sql) |
| **03. Filtering & Aggregations** | `WHERE`, Pattern matching (`LIKE`), `GROUP BY`, `HAVING`, Aggregates (`COUNT`, `SUM`, `AVG`) | [`03_queries_and_aggregations.sql`](03_basic_to_advanced_queries/03_queries_and_aggregations.sql) |
| **04. Joins Mastery** | `INNER JOIN`, `LEFT JOIN`, `CROSS JOIN`, Multi-table relationships, Entity integrity | [`04_joins_practice.sql`](04_joins_mastery/04_joins_practice.sql) |
| **05. Window Functions & CTEs** | `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`, `PARTITION BY`, Common Table Expressions (`WITH`) | [`05_advanced_analytical_sql.sql`](05_window_functions_and_subqueries/05_advanced_analytical_sql.sql) |
| **06. Python & SQL Connectivity** | `sqlite3`, `pandas.read_sql()`, Automated query execution, Parameterized queries | [`query_runner.py`](06_python_sql_integration/query_runner.py) |

---

## 🛒 Included Practice Database (`retail_store.db`)

This repository comes pre-loaded with a realistic, populated e-commerce database (`retail_store.db`):
* 👤 **`customers`** (10 records: IDs, names, emails, cities, signup dates)
* 📦 **`products`** (10 records: Electronics, Accessories, Home & Living, Travel, prices, stock)
* 🛍️ **`orders`** (10 orders: statuses, total amounts, foreign key to customers)
* 🧾 **`order_items`** (14 line items: quantities, prices, foreign keys to orders & products)

### 🚀 Running SQL Queries Instantly with Python

You don't need to install any heavy database server. Python has built-in SQLite:

```bash
# Run the interactive query runner
python database_foundations/06_python_sql_integration/query_runner.py
```
