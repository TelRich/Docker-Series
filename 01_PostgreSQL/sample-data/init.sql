-- ====================================================
-- PostgreSQL starter data for TelRich Data Docker demo
-- Simple tables with a few rows for quick verification
-- ====================================================

-- Create a customers table with three sample people
CREATE TABLE IF NOT EXISTS customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    country VARCHAR(50)
);

INSERT INTO customers (first_name, last_name, email, country) VALUES
    ('Ada', 'Okafor', 'ada.okafor@example.com', 'Nigeria'),
    ('James', 'Smith', 'james.smith@example.com', 'United States'),
    ('Maria', 'Gonzalez', 'maria.gonzalez@example.com', 'Spain')
ON CONFLICT (email) DO NOTHING;

-- Create a very small orders table linked to customers
CREATE TABLE IF NOT EXISTS orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date DATE DEFAULT CURRENT_DATE,
    total_amount NUMERIC(10,2) NOT NULL
);

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
    (1, CURRENT_DATE - INTERVAL '7 days', 120.50),
    (1, CURRENT_DATE - INTERVAL '2 days', 59.99),
    (2, CURRENT_DATE - INTERVAL '1 day', 300.00)
ON CONFLICT DO NOTHING;

-- A helper view that totals spend per customer for the video demo
CREATE OR REPLACE VIEW customer_order_totals AS
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    COUNT(o.order_id) AS orders_placed,
    COALESCE(SUM(o.total_amount), 0) AS total_spent
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC;

-- Print a notice so viewers know the script finished
DO $$
BEGIN
    RAISE NOTICE 'Sample data ready. Try: SELECT * FROM customer_order_totals;';
END $$;
