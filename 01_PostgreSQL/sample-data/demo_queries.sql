-- ============================================
-- Beginner-friendly demo queries for the video
-- ============================================

-- 1) Check that the tables were created
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

-- 2) View all customers
SELECT *
FROM customers
ORDER BY customer_id;

-- 3) View recent orders with the customer name
SELECT
    o.order_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    o.order_date,
    o.total_amount
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
ORDER BY o.order_date DESC;

-- 4) Simple summary view created by init.sql
SELECT *
FROM customer_order_totals;

-- Bonus: try adding your own customer
-- INSERT INTO customers (first_name, last_name, email, country)
-- VALUES ('Zara', 'Mustafa', 'zara.mustafa@example.com', 'Kenya');
