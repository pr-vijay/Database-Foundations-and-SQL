-- ==============================================================================
-- Lesson 2: All Advanced Joins Master Script
-- Comprehensive SQL Queries: CROSS, INNER, LEFT, RIGHT, FULL, and SELF Joins
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- 1. CROSS JOIN (Cartesian Product: M x N)
-- ------------------------------------------------------------------------------
-- Use Case: Generate complete catalog variations for eCommerce SKU generation.
-- 3 sizes x 3 colors = 9 product SKU variants.
SELECT 
    s.size_code,
    c.color_name,
    'SKU-' || UPPER(SUBSTR(s.size_code, 1, 1)) || '-' || UPPER(SUBSTR(c.color_name, 1, 3)) AS generated_sku
FROM sizes s
CROSS JOIN colors c
ORDER BY s.size_code, c.color_name;

-- ------------------------------------------------------------------------------
-- 2. INNER JOIN (Exact Key Matches: A ∩ B)
-- ------------------------------------------------------------------------------
-- Use Case: Fetch all orders placed by registered customers.
-- Note: Excludes customers without orders (Kabir, Arjun) and orders without customers (5005).
SELECT 
    o.order_id,
    o.order_date,
    c.customer_id,
    c.name AS customer_name,
    c.city,
    o.order_amount
FROM orders o
INNER JOIN customers c 
    ON o.customer_id = c.customer_id
ORDER BY o.order_id ASC;

-- ------------------------------------------------------------------------------
-- 3. LEFT JOIN & ANTI-JOIN (Preserve Left Side)
-- ------------------------------------------------------------------------------
-- Query 3A: Complete Customer Activity Report
-- Returns ALL customers, calculating their total spend and order count.
SELECT 
    c.customer_id,
    c.name AS customer_name,
    c.city,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.order_amount), 0.0) AS total_spent
FROM customers c
LEFT JOIN orders o 
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name, c.city
ORDER BY total_spent DESC;

-- Query 3B: The Anti-Join (Find Inactive Customers with 0 Orders)
-- Identifies users who registered but never placed an order.
SELECT 
    c.customer_id,
    c.name AS customer_name,
    c.city,
    c.email
FROM customers c
LEFT JOIN orders o 
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- ------------------------------------------------------------------------------
-- 4. RIGHT JOIN (Preserve Right Side)
-- ------------------------------------------------------------------------------
-- Use Case: Product Inventory & Sales Audit.
-- Find all products, including those that were NEVER ordered (P05 Desk Lamp).
-- (Standard ANSI / PostgreSQL Syntax)
-- SELECT 
--     p.product_id,
--     p.product_name,
--     p.category,
--     oi.quantity,
--     oi.unit_price
-- FROM order_items oi
-- RIGHT JOIN products p 
--     ON oi.product_id = p.product_id;

-- Universal / SQLite Equivalent (Swapping table order with LEFT JOIN):
SELECT 
    p.product_id,
    p.product_name,
    p.category,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.0) AS total_revenue
FROM products p
LEFT JOIN order_items oi 
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_revenue DESC;

-- ------------------------------------------------------------------------------
-- 5. FULL OUTER JOIN (The Complete Union: A ∪ B)
-- ------------------------------------------------------------------------------
-- Use Case: Full Department & Employee Audit.
-- Shows departments with no staff (Legal) and employees without a department (Dev).
-- (Native PostgreSQL Syntax)
-- SELECT 
--     d.department_name,
--     e.employee_name,
--     e.role
-- FROM departments d
-- FULL OUTER JOIN employees e 
--     ON d.department_id = e.department_id;

-- Universal / SQLite Emulation using UNION ALL:
SELECT 
    d.department_id,
    d.department_name,
    e.employee_id,
    e.employee_name,
    e.role
FROM departments d
LEFT JOIN employees e 
    ON d.department_id = e.department_id
UNION ALL
SELECT 
    d.department_id,
    d.department_name,
    e.employee_id,
    e.employee_name,
    e.role
FROM employees e
LEFT JOIN departments d 
    ON e.department_id = d.department_id
WHERE d.department_id IS NULL
ORDER BY department_name NULLS LAST;

-- ------------------------------------------------------------------------------
-- 6. SELF JOIN (Hierarchical Relationships: Employee -> Manager)
-- ------------------------------------------------------------------------------
-- Use Case: Map out organizational reporting lines.
-- Uses LEFT JOIN so the Director (Vikram, manager_id = NULL) is still displayed.
SELECT 
    e.employee_id,
    e.employee_name AS employee,
    e.role AS employee_role,
    COALESCE(m.employee_name, '--- Top Executive (No Manager) ---') AS reporting_manager
FROM employees e
LEFT JOIN employees m 
    ON e.manager_id = m.employee_id
ORDER BY e.employee_id ASC;

-- Query 6B: Peer Comparison (Self Join on Same Department)
-- Find employees in the same department who earn different salaries.
SELECT 
    e1.employee_name AS employee_1,
    e2.employee_name AS employee_2,
    e1.department_id,
    e1.salary AS salary_1,
    e2.salary AS salary_2
FROM employees e1
INNER JOIN employees e2 
    ON e1.department_id = e2.department_id 
    AND e1.employee_id < e2.employee_id -- Avoids duplicate and self pairs
ORDER BY e1.department_id, e1.employee_name;

-- ------------------------------------------------------------------------------
-- 7. MULTI-TABLE JOIN (Chaining 4 Tables)
-- ------------------------------------------------------------------------------
-- Use Case: Complete Customer Invoice Breakdown.
SELECT 
    o.order_id,
    o.order_date,
    COALESCE(c.name, 'Guest Customer') AS customer_name,
    c.city,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS line_total
FROM orders o
LEFT JOIN customers c 
    ON o.customer_id = c.customer_id
INNER JOIN order_items oi 
    ON o.order_id = oi.order_id
INNER JOIN products p 
    ON oi.product_id = p.product_id
ORDER BY o.order_id ASC, oi.item_id ASC;

-- ------------------------------------------------------------------------------
-- 8. ON vs WHERE in OUTER JOINS (The Classic Filtering Gotcha)
-- ------------------------------------------------------------------------------
-- Test 1: Filtering in the ON Clause (Correct: Keeps all customers)
SELECT 
    c.name AS customer_name,
    o.order_id,
    o.order_date,
    o.order_amount
FROM customers c
LEFT JOIN orders o 
    ON c.customer_id = o.customer_id 
    AND o.order_date >= '2026-02-01'
ORDER BY c.customer_id;

-- Test 2: Filtering in the WHERE Clause (Accidentally converts to INNER JOIN!)
-- Only customers who have an order in February are returned; all others are eliminated.
SELECT 
    c.name AS customer_name,
    o.order_id,
    o.order_date,
    o.order_amount
FROM customers c
LEFT JOIN orders o 
    ON c.customer_id = o.customer_id
WHERE o.order_date >= '2026-02-01'
ORDER BY c.customer_id;
