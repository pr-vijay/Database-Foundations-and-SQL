-- Module 1: RDBMS Schema & Integrity Constraints
-- Concept: Primary Keys, Foreign Keys, Unique, Not Null, Default

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department TEXT CHECK(department IN ('Engineering', 'Sales', 'HR', 'Finance')),
    salary REAL NOT NULL CHECK(salary > 0),
    hire_date DATE DEFAULT CURRENT_DATE
);
