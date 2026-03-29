SELECT country,
        SUM(quantity * unit_price) AS revenue
FROM customers
JOIN orders USING (customer_id)
JOIN order_items USING (invoice_no)
GROUP BY country
ORDER BY revenue DESC;