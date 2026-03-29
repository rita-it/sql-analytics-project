SELECT 
    customer_id,
    COUNT(DISTINCT invoice_no) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(DISTINCT invoice_no) > 1;