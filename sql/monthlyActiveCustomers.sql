SELECT 
    DATE_TRUNC('month', invoice_date::timestamp) AS month,
    COUNT(DISTINCT customer_id) AS active_customers
FROM orders
GROUP BY month
ORDER BY month;