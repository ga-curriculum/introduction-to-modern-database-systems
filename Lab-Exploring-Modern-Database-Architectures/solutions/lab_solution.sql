-- =============================================================
-- Lab: Exploring Modern Database Architectures
-- SOLUTION FILE — Instructor Reference Only
-- Module 1 — Introduction to Modern Database Systems
-- Database Management with AI Integration | General Assembly
-- =============================================================


-- ---------------------------------------------------------------
-- TASK 1 — Schema Exploration
-- ---------------------------------------------------------------
SELECT 'categories'  AS table_name, COUNT(*) AS row_count FROM categories
UNION ALL
SELECT 'customers',  COUNT(*) FROM customers
UNION ALL
SELECT 'products',   COUNT(*) FROM products
UNION ALL
SELECT 'orders',     COUNT(*) FROM orders
UNION ALL
SELECT 'order_items',COUNT(*) FROM order_items;

-- Expected output:
--  table_name  | row_count
-- -------------+-----------
--  categories  |         6
--  customers   |        15
--  products    |        20
--  orders      |        25
--  order_items |        50


-- ---------------------------------------------------------------
-- TASK 2 — Products and Categories
-- ---------------------------------------------------------------
SELECT
    p.name         AS product_name,
    c.name         AS category_name,
    p.price,
    p.stock_qty
FROM products p
JOIN categories c ON p.category_id = c.id
ORDER BY c.name ASC, p.name ASC;

-- Expected output: 20 rows
-- Ordered alphabetically by category, then product name within each category.
-- Categories: Books (3), Clothing (3), Electronics (4), Health & Beauty (4),
--             Home & Kitchen (3), Sports & Outdoors (3)


-- ---------------------------------------------------------------
-- TASK 3 — Order Status Summary
-- ---------------------------------------------------------------
SELECT
    status,
    COUNT(*) AS order_count
FROM orders
GROUP BY status
ORDER BY order_count DESC;

-- Expected output:
--  status     | order_count
-- ------------+-------------
--  completed  |          18
--  pending    |           3
--  processing |           2
--  cancelled  |           2
--  refunded   |           1


-- ---------------------------------------------------------------
-- TASK 4 — Top 5 Customers by Spending
-- ---------------------------------------------------------------
SELECT
    c.first_name || ' ' || c.last_name AS full_name,
    c.country,
    ROUND(SUM(o.total_amount), 2)      AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.first_name, c.last_name, c.country
ORDER BY total_spent DESC
LIMIT 5;

-- Expected output (approximate — depends on all orders included):
--  full_name          | country        | total_spent
-- --------------------+----------------+-------------
--  Claudia Becker     | Germany        |      247.98
--  Alice Johnson      | United States  |      214.97
--  Mohamed Al-Rashid  | UAE            |      129.96
--  Mei Chen           | China          |      171.97
--  Sofia Martins      | Brazil         |      209.97


-- ---------------------------------------------------------------
-- TASK 5 — Orders with Customer Details (2024 Only)
-- ---------------------------------------------------------------
SELECT
    c.first_name || ' ' || c.last_name AS full_name,
    o.order_date,
    o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.id
WHERE o.order_date >= '2024-01-01'
  AND o.order_date < '2025-01-01'
ORDER BY o.order_date DESC;

-- Expected output: 25 rows (all orders in the seed data are from 2024)
-- Most recent first; includes customers from all countries.


-- ---------------------------------------------------------------
-- TASK 6 — Low Stock Alert
-- ---------------------------------------------------------------
SELECT
    p.name         AS product_name,
    c.name         AS category_name,
    p.price,
    p.stock_qty
FROM products p
JOIN categories c ON p.category_id = c.id
WHERE p.stock_qty < 20
ORDER BY p.stock_qty ASC;

-- Expected output: 6 rows
--  product_name                          | category_name     | price  | stock_qty
-- ---------------------------------------+-------------------+--------+-----------
--  Magnesium Glycinate — 120 Capsules    | Health & Beauty   |  22.00 |         0
--  Collagen Peptides Powder — 500g       | Health & Beauty   |  38.00 |         3
--  Foam Roller — High Density            | Sports & Outdoors |  27.00 |         5
--  Merino Wool Running Socks — 3 Pack    | Clothing          |  18.00 |        15
--  Hydration Running Vest — 10L          | Sports & Outdoors |  85.00 |        12
--  Lightweight Packable Rain Jacket      | Clothing          |  75.00 |         8


-- ---------------------------------------------------------------
-- TASK 7 — Average Order Value by Country
-- ---------------------------------------------------------------
SELECT
    c.country,
    COUNT(o.id)                        AS order_count,
    ROUND(AVG(o.total_amount), 2)      AS avg_order_value
FROM orders o
JOIN customers c ON o.customer_id = c.id
GROUP BY c.country
HAVING COUNT(o.id) >= 2
ORDER BY avg_order_value DESC;

-- Expected output: countries with 2+ orders
-- United States (Alice, 2 orders), UAE (Mohamed, 3 orders),
-- Brazil (Sofia, 2 orders), Japan (Yuki, 2 orders),
-- Sweden (Lars, 2 orders), India (Priya, 2 orders),
-- Germany (Claudia, 2 orders), China (Mei, 2 orders), Australia (Noah, 2 orders)


-- ---------------------------------------------------------------
-- TASK 8 — Customers Who Have Never Ordered
-- ---------------------------------------------------------------
-- Option A: LEFT JOIN
SELECT
    c.first_name || ' ' || c.last_name AS full_name,
    c.email,
    c.created_at
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
WHERE o.id IS NULL
ORDER BY c.created_at ASC;

-- Option B: NOT EXISTS (equivalent result)
SELECT
    c.first_name || ' ' || c.last_name AS full_name,
    c.email,
    c.created_at
FROM customers c
WHERE NOT EXISTS (
    SELECT 1 FROM orders o WHERE o.customer_id = c.id
)
ORDER BY c.created_at ASC;

-- Expected output: customers with no orders in the seed data
-- (Amara Diallo and any others not referenced in the orders insert)
-- Exact list depends on seed data — should be 1 row: Amara Diallo


-- ---------------------------------------------------------------
-- TASK 9 — Monthly Revenue Trend
-- ---------------------------------------------------------------
SELECT
    TO_CHAR(date_trunc('month', order_date), 'YYYY-MM') AS month,
    ROUND(SUM(total_amount), 2)                          AS total_revenue
FROM orders
WHERE status = 'completed'
GROUP BY date_trunc('month', order_date)
ORDER BY date_trunc('month', order_date) ASC;

-- Expected output: monthly revenue from January 2024 through August 2024
-- Shows upward trend through spring, reflecting growing customer base.


-- ---------------------------------------------------------------
-- TASK 10 — Sample Open-Ended Solution
-- ---------------------------------------------------------------
-- Business question: Which product has generated the most total revenue?

SELECT
    p.name                            AS product_name,
    c.name                            AS category_name,
    SUM(oi.quantity * oi.unit_price)  AS total_revenue,
    SUM(oi.quantity)                  AS units_sold
FROM order_items oi
JOIN products p   ON oi.product_id = p.id
JOIN categories c ON p.category_id  = c.id
JOIN orders o     ON oi.order_id    = o.id
WHERE o.status = 'completed'
GROUP BY p.id, p.name, c.name
ORDER BY total_revenue DESC
LIMIT 10;

-- Expected output: Mechanical Keyboard and Wireless Headphones
-- should dominate — high unit price and relatively frequent appearance in orders.

-- ---------------------------------------------------------------
-- STRETCH GOAL — Window Function (Customer Rank by Country)
-- ---------------------------------------------------------------
SELECT
    c.first_name || ' ' || c.last_name                                  AS full_name,
    c.country,
    ROUND(SUM(o.total_amount), 2)                                        AS total_spent,
    RANK() OVER (PARTITION BY c.country ORDER BY SUM(o.total_amount) DESC) AS country_rank
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.first_name, c.last_name, c.country
ORDER BY c.country, country_rank;

-- Expected output: within each country, customers ranked by spend.
-- Countries with only one ordering customer all show rank = 1.
-- United States: Alice Johnson, rank 1 (only US customer with orders).
