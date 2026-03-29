CREATE TABLE customers(
    customer_id INT PRIMARY KEY,
    country TEXT
);

CREATE TABLE products(
    stock_code TEXT PRIMARY KEY,
    description TEXT
);

CREATE TABLE orders(
    invoice_no TEXT PRIMARY KEY,
    customer_id INT,
    invoice_date TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items(
    invoice_no TEXT,
    stock_code TEXT,
    quantity INT,
    unit_price NUMERIC,
    FOREIGN KEY (invoice_no) REFERENCES orders(invoice_no),
    FOREIGN KEY (stock_code) REFERENCES products(stock_code)
);