SELECT 
    customer_id,
    SUM(quantity * unit_price) AS total_spent
FROM orders
JOIN order_items USING (invoice_no)
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10;