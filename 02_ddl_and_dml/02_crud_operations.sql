-- Module 2: DDL & DML (CRUD Operations)

-- 1. INSERT (Create)
INSERT INTO products (product_name, category, price, stock_quantity)
VALUES ('Ultra-Wide 34-inch Monitor', 'Electronics', 27999.00, 15);

-- 2. SELECT (Read)
SELECT product_id, product_name, price, stock_quantity 
FROM products 
WHERE category = 'Electronics' AND price > 3000;

-- 3. UPDATE (Update)
UPDATE products 
SET price = price * 0.90 
WHERE category = 'Electronics'; -- 10% discount

-- 4. DELETE (Delete)
DELETE FROM products 
WHERE stock_quantity = 0;
