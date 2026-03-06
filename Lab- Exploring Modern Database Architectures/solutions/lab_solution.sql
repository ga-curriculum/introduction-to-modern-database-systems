-- =============================================================
-- Lab: Exploring Modern Database Architectures
-- SOLUTION FILE — Instructor Reference Only
-- Module 1 — Introduction to Modern Database Systems
-- Database Management with AI Integration | General Assembly
-- =============================================================

-- ---------------------------------------------------------------
-- TASK 1 — Explore the Schema
-- ---------------------------------------------------------------
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

-- Expected output: categories, customers, order_items, orders, products


-- ---------------------------------------------------------------
-- TASK 2 — Inspect a Table's Columns
-- ---------------------------------------------------------------
SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'orders'
ORDER BY ordinal_position;

-- Expected columns: order_id, customer_id, order_date, status


-- ---------------------------------------------------------------
-- TASK 3 — Find All Foreign Key Relationships
-- ---------------------------------------------------------------
SELECT
    tc.table_name    AS source_table,
    kcu.column_name  AS source_column,
    ccu.table_name   AS target_table,
    ccu.column_name  AS target_column
FROM information_schema.table_constraints AS tc
JOIN information_schema.key_column_usage AS kcu
    ON tc.constraint_name = kcu.constraint_name
    AND tc.table_schema   = kcu.table_schema
JOIN information_schema.constraint_column_usage AS ccu
    ON ccu.constraint_name = tc.constraint_name
    AND ccu.table_schema   = tc.table_schema
WHERE tc.constraint_type = 'FOREIGN KEY'
ORDER BY source_table;

-- Expected: 3 FK relationships
--   order_items.order_id   → orders.order_id
--   order_items.product_id → products.product_id
--   orders.customer_id     → customers.customer_id
--   products.category_id   → categories.category_id


-- ---------------------------------------------------------------
-- TASK 4 — Basic SELECT
-- ---------------------------------------------------------------
SELECT full_name, email, country, signup_date
FROM customers
WHERE signup_date > '2023-04-01'
ORDER BY signup_date ASC;

-- Expected: 6 rows (Ravi Patel onward)


-- ---------------------------------------------------------------
-- TASK 5 — Aggregate Query
-- ---------------------------------------------------------------
SELECT
    c.full_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.full_name
ORDER BY total_orders DESC;

-- Note: LEFT JOIN ensures customers with 0 orders also appear.
-- Ana Costa and Miguel Ferreira should show 2 orders each.


-- ---------------------------------------------------------------
-- TASK 6 — JOIN Across Three Tables
-- ---------------------------------------------------------------
SELECT
    p.name           AS product_name,
    cat.name         AS category_name,
    SUM(oi.quantity) AS total_qty_sold
FROM order_items oi
JOIN products  p   ON oi.product_id  = p.product_id
JOIN categories cat ON p.category_id = cat.category_id
GROUP BY p.name, cat.name
ORDER BY total_qty_sold DESC;


-- ---------------------------------------------------------------
-- TASK 7 — Revenue per Order
-- ---------------------------------------------------------------
SELECT
    o.order_id,
    c.full_name                           AS customer_name,
    o.order_date,
    SUM(oi.quantity * oi.unit_price)      AS order_total
FROM orders o
JOIN customers   c  ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id    = oi.order_id
GROUP BY o.order_id, c.full_name, o.order_date
ORDER BY order_total DESC;


-- ---------------------------------------------------------------
-- TASK 8 — Filter by Status
-- ---------------------------------------------------------------
SELECT
    o.order_id,
    c.full_name AS customer_name,
    o.order_date,
    o.status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.status IN ('pending', 'shipped')
ORDER BY o.order_date;


-- ---------------------------------------------------------------
-- TASK 9 — Products Never Ordered
-- ---------------------------------------------------------------
SELECT
    p.product_id,
    p.name        AS product_name,
    p.unit_price,
    p.stock_qty
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.item_id IS NULL;

-- Expected: 'Office Suite Annual Plan' (product_id 10) has never been ordered


-- ---------------------------------------------------------------
-- TASK 10 — Reflection Query (sample answer)
-- ---------------------------------------------------------------
-- BUSINESS QUESTION: Which country generates the most revenue?
SELECT
    c.country,
    SUM(oi.quantity * oi.unit_price) AS total_revenue,
    COUNT(DISTINCT o.order_id)       AS total_orders
FROM customers c
JOIN orders      o  ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id    = oi.order_id
GROUP BY c.country
ORDER BY total_revenue DESC;
