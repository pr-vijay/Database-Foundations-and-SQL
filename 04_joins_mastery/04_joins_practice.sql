-- Module 4: Joins Mastery (INNER, LEFT, Self Joins)

-- Complete Order Details Join: Customers + Orders + Products
SELECT 
    o.order_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.city,
    p.product_name,
    oi.quantity,
    oi.item_price,
    (oi.quantity * oi.item_price) AS line_total,
    o.order_status
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN order_items oi ON o.order_id = oi.order_id
INNER JOIN products p ON oi.product_id = p.product_id
ORDER BY o.order_id ASC;
