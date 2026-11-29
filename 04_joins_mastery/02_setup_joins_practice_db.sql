-- ==============================================================================
-- Lesson 2: Relational Schema & Seeding for Advanced Joins Mastery
-- Compatible with SQLite3, PostgreSQL, MySQL
-- ==============================================================================

-- Clean up existing tables
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS colors;
DROP TABLE IF EXISTS sizes;

-- ------------------------------------------------------------------------------
-- 1. E-Commerce Domain: Customers, Orders, Products, Order Items
-- ------------------------------------------------------------------------------

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    city TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER, -- Nullable to simulate guest checkouts
    order_date DATE NOT NULL,
    order_amount REAL NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE products (
    product_id TEXT PRIMARY KEY,
    product_name TEXT NOT NULL,
    category TEXT NOT NULL,
    price REAL NOT NULL
);

CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id TEXT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price REAL NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- ------------------------------------------------------------------------------
-- 2. Enterprise Hierarchy Domain: Departments and Employees (Self-Referencing)
-- ------------------------------------------------------------------------------

CREATE TABLE departments (
    department_id TEXT PRIMARY KEY,
    department_name TEXT NOT NULL,
    budget REAL NOT NULL
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL,
    role TEXT NOT NULL,
    salary REAL NOT NULL,
    department_id TEXT, -- Nullable for contractors / unassigned staff
    manager_id INTEGER, -- Self-referencing Foreign Key to employees(employee_id)
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

-- ------------------------------------------------------------------------------
-- 3. Matrix Domain (For CROSS JOIN): Sizes and Colors
-- ------------------------------------------------------------------------------

CREATE TABLE sizes (
    size_code TEXT PRIMARY KEY
);

CREATE TABLE colors (
    color_name TEXT PRIMARY KEY
);

-- ==============================================================================
-- Seeding Data with Real-World Edge Cases
-- ==============================================================================

-- Customers (103 Kabir and 105 Arjun have NO orders)
INSERT INTO customers (customer_id, name, city, email) VALUES
    (101, 'Aman', 'Delhi', 'aman@example.com'),
    (102, 'Riya', 'Mumbai', 'riya@example.com'),
    (103, 'Kabir', 'Pune', 'kabir@example.com'),
    (104, 'Neha', 'Delhi', 'neha@example.com'),
    (105, 'Arjun', 'Bengaluru', 'arjun@example.com');

-- Orders (Order 5005 has customer_id = NULL for guest checkout)
INSERT INTO orders (order_id, customer_id, order_date, order_amount) VALUES
    (5001, 101, '2026-01-10', 4500.00),
    (5002, 101, '2026-01-15', 1200.00),
    (5003, 102, '2026-01-18', 8900.00),
    (5004, 104, '2026-02-01', 3400.00),
    (5005, NULL, '2026-02-05', 2100.00);

-- Products (P05 Desk Lamp is never ordered)
INSERT INTO products (product_id, product_name, category, price) VALUES
    ('P01', 'Mechanical Keyboard', 'Electronics', 3500.00),
    ('P02', 'Ergonomic Mouse', 'Electronics', 1500.00),
    ('P03', '4K Monitor', 'Electronics', 22000.00),
    ('P04', 'Noise-Cancelling Headphones', 'Audio', 8000.00),
    ('P05', 'Desk Lamp', 'Accessories', 1200.00);

-- Order Items
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES
    (1, 5001, 'P01', 1, 3500.00),
    (2, 5001, 'P02', 1, 1500.00),
    (3, 5002, 'P02', 1, 1200.00),
    (4, 5003, 'P03', 1, 8900.00),
    (5, 5004, 'P01', 1, 3400.00),
    (6, 5005, 'P04', 1, 2100.00);

-- Departments (D05 Legal has NO employees assigned)
INSERT INTO departments (department_id, department_name, budget) VALUES
    ('D01', 'Engineering', 500000.00),
    ('D02', 'Product', 350000.00),
    ('D03', 'Marketing', 250000.00),
    ('D04', 'Human Resources', 150000.00),
    ('D05', 'Legal', 200000.00);

-- Employees (E1 Vikram has NULL manager; E7 Dev has NULL department_id)
INSERT INTO employees (employee_id, employee_name, role, salary, department_id, manager_id) VALUES
    (1, 'Vikram', 'VP Engineering / Director', 180000.00, 'D01', NULL),
    (2, 'Ananya', 'Engineering Manager', 125000.00, 'D01', 1),
    (3, 'Rohan', 'Senior Software Engineer', 95000.00, 'D01', 2),
    (4, 'Priya', 'Principal Product Manager', 130000.00, 'D02', 1),
    (5, 'Sameer', 'UI/UX Designer', 85000.00, 'D02', 4),
    (6, 'Pooja', 'Growth Marketing Lead', 90000.00, 'D03', 1),
    (7, 'Dev', 'External Specialist / Contractor', 75000.00, NULL, 3);

-- Matrix Data
INSERT INTO sizes (size_code) VALUES ('Small'), ('Medium'), ('Large');
INSERT INTO colors (color_name) VALUES ('Midnight Black'), ('Glacier White'), ('Space Grey');
