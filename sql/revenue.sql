SELECT 
    DATE_TRUNC('month', invoice_date::timestamp) AS month,
    SUM(quantity * unit_price) AS revenue
FROM orders
JOIN order_items USING (invoice_no)
GROUP BY month
ORDER BY month;