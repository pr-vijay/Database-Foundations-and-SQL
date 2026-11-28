-- Module 5: Window Functions & CTEs (Common Table Expressions)

-- Rank products by price within each category using DENSE_RANK()
WITH CategoryPricing AS (
    SELECT 
        product_name,
        category,
        price,
        DENSE_RANK() OVER (PARTITION BY category ORDER BY price DESC) as price_rank_in_category,
        AVG(price) OVER (PARTITION BY category) as category_avg_price
    FROM products
)
SELECT * 
FROM CategoryPricing
WHERE price_rank_in_category <= 2;
