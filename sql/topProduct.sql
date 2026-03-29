SELECT 
    stock_code,
    SUM(quantity) AS total_sold
FROM order_items
GROUP BY stock_code
ORDER BY total_sold DESC
LIMIT 10;