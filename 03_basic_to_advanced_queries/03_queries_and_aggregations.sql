-- Module 3: Grouping & Aggregations (GROUP BY & HAVING)

-- Find total revenue and average price per category
SELECT 
    category,
    COUNT(product_id) AS total_products,
    ROUND(AVG(price), 2) AS avg_price,
    MAX(price) AS most_expensive,
    MIN(price) AS cheapest
FROM products
GROUP BY category
HAVING COUNT(product_id) >= 2
ORDER BY avg_price DESC;
