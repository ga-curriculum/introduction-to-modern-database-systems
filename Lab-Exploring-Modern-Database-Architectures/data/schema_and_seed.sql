-- =============================================================
-- Lab: Exploring Modern Database Architectures
-- Module 1 — Introduction to Modern Database Systems
-- Database Management with AI Integration | General Assembly
-- =============================================================
-- This script creates and populates the lab database schema.
-- Run this file first to set up your environment.
--
-- Usage:
--   createdb lab_module1
--   psql -U your_username -d lab_module1 -f schema_and_seed.sql
-- =============================================================


-- =============================================================
-- DROP EXISTING TABLES (safe re-run)
-- =============================================================
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;


-- =============================================================
-- 1. CATEGORIES
-- =============================================================
CREATE TABLE categories (
    id          SERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);


-- =============================================================
-- 2. CUSTOMERS
-- =============================================================
CREATE TABLE customers (
    id          SERIAL PRIMARY KEY,
    first_name  VARCHAR(100) NOT NULL,
    last_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(255) NOT NULL UNIQUE,
    country     VARCHAR(100) NOT NULL,
    created_at  TIMESTAMP NOT NULL DEFAULT NOW()
);


-- =============================================================
-- 3. PRODUCTS
-- =============================================================
CREATE TABLE products (
    id          SERIAL PRIMARY KEY,
    name        VARCHAR(200) NOT NULL,
    category_id INTEGER NOT NULL REFERENCES categories(id),
    price       NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    stock_qty   INTEGER NOT NULL DEFAULT 0 CHECK (stock_qty >= 0),
    created_at  TIMESTAMP NOT NULL DEFAULT NOW()
);


-- =============================================================
-- 4. ORDERS
-- =============================================================
CREATE TABLE orders (
    id           SERIAL PRIMARY KEY,
    customer_id  INTEGER NOT NULL REFERENCES customers(id),
    order_date   TIMESTAMP NOT NULL DEFAULT NOW(),
    status       VARCHAR(50) NOT NULL
                     CHECK (status IN ('pending', 'processing', 'completed', 'cancelled', 'refunded')),
    total_amount NUMERIC(10, 2) NOT NULL CHECK (total_amount >= 0)
);


-- =============================================================
-- 5. ORDER ITEMS
-- =============================================================
CREATE TABLE order_items (
    id          SERIAL PRIMARY KEY,
    order_id    INTEGER NOT NULL REFERENCES orders(id),
    product_id  INTEGER NOT NULL REFERENCES products(id),
    quantity    INTEGER NOT NULL CHECK (quantity > 0),
    unit_price  NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0)
);


-- =============================================================
-- INDEXES
-- =============================================================
CREATE INDEX idx_products_category_id   ON products(category_id);
CREATE INDEX idx_orders_customer_id     ON orders(customer_id);
CREATE INDEX idx_orders_order_date      ON orders(order_date);
CREATE INDEX idx_orders_status          ON orders(status);
CREATE INDEX idx_order_items_order_id   ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);


-- =============================================================
-- SEED DATA — CATEGORIES
-- =============================================================
INSERT INTO categories (name, description) VALUES
    ('Electronics',       'Consumer electronics, gadgets, and accessories'),
    ('Books',             'Print and digital books across all genres'),
    ('Clothing',          'Apparel for all ages and seasons'),
    ('Home & Kitchen',    'Cookware, appliances, and home essentials'),
    ('Sports & Outdoors', 'Equipment and gear for sports and outdoor activities'),
    ('Health & Beauty',   'Personal care, vitamins, and wellness products');


-- =============================================================
-- SEED DATA — CUSTOMERS
-- =============================================================
INSERT INTO customers (first_name, last_name, email, country, created_at) VALUES
    ('Alice',     'Johnson',   'alice.johnson@email.com',     'United States', '2023-01-15 09:22:00'),
    ('Mohamed',   'Al-Rashid', 'mohamed.alrashid@email.com',  'UAE',           '2023-02-03 14:10:00'),
    ('Sofia',     'Martins',   'sofia.martins@email.com',     'Brazil',        '2023-02-18 11:05:00'),
    ('Yuki',      'Tanaka',    'yuki.tanaka@email.com',       'Japan',         '2023-03-07 08:44:00'),
    ('Lars',      'Eriksson',  'lars.eriksson@email.com',     'Sweden',        '2023-03-22 16:30:00'),
    ('Priya',     'Sharma',    'priya.sharma@email.com',      'India',         '2023-04-01 10:15:00'),
    ('James',     'Okafor',    'james.okafor@email.com',      'Nigeria',       '2023-04-14 13:20:00'),
    ('Claudia',   'Becker',    'claudia.becker@email.com',    'Germany',       '2023-05-09 09:55:00'),
    ('Alejandro', 'Reyes',     'alejandro.reyes@email.com',   'Mexico',        '2023-05-27 15:40:00'),
    ('Mei',       'Chen',      'mei.chen@email.com',          'China',         '2023-06-11 07:30:00'),
    ('Fatima',    'Benali',    'fatima.benali@email.com',     'Morocco',       '2023-07-03 12:00:00'),
    ('David',     'Nguyen',    'david.nguyen@email.com',      'Vietnam',       '2023-07-19 18:22:00'),
    ('Amara',     'Diallo',    'amara.diallo@email.com',      'Senegal',       '2023-08-05 10:10:00'),
    ('Olga',      'Petrov',    'olga.petrov@email.com',       'Russia',        '2023-09-12 14:35:00'),
    ('Noah',      'Williams',  'noah.williams@email.com',     'Australia',     '2023-10-01 09:00:00');


-- =============================================================
-- SEED DATA — PRODUCTS
-- =============================================================
INSERT INTO products (name, category_id, price, stock_qty, created_at) VALUES
    -- Electronics (category 1)
    ('Wireless Noise-Cancelling Headphones',    1,  89.99,  45, '2023-01-10 10:00:00'),
    ('USB-C Charging Hub — 7 Port',             1,  34.99,  80, '2023-01-10 10:00:00'),
    ('Mechanical Keyboard — Tenkeyless',        1, 119.00,  30, '2023-02-01 10:00:00'),
    ('Portable Bluetooth Speaker',              1,  59.99,  60, '2023-02-01 10:00:00'),
    -- Books (category 2)
    ('Designing Data-Intensive Applications',   2,  45.00, 200, '2023-01-10 10:00:00'),
    ('The Pragmatic Programmer',                2,  39.99, 150, '2023-01-10 10:00:00'),
    ('Python Crash Course — 3rd Edition',       2,  29.99, 300, '2023-03-01 10:00:00'),
    -- Clothing (category 3)
    ('Merino Wool Running Socks — 3 Pack',      3,  18.00,  15, '2023-02-15 10:00:00'),
    ('Lightweight Packable Rain Jacket',        3,  75.00,   8, '2023-02-15 10:00:00'),
    ('Organic Cotton T-Shirt — Unisex',         3,  22.00, 120, '2023-04-01 10:00:00'),
    -- Home & Kitchen (category 4)
    ('Stainless Steel French Press — 1L',       4,  28.50,  55, '2023-03-01 10:00:00'),
    ('Bamboo Cutting Board Set — 3 Piece',      4,  24.99,  40, '2023-03-01 10:00:00'),
    ('Cast Iron Skillet — 10 Inch',             4,  49.99,  25, '2023-05-01 10:00:00'),
    -- Sports & Outdoors (category 5)
    ('Foam Roller — High Density',              5,  27.00,   5, '2023-04-01 10:00:00'),
    ('Resistance Bands Set — 5 Levels',         5,  19.99,  70, '2023-04-01 10:00:00'),
    ('Hydration Running Vest — 10L',            5,  85.00,  12, '2023-06-01 10:00:00'),
    -- Health & Beauty (category 6)
    ('Magnesium Glycinate — 120 Capsules',      6,  22.00,   0, '2023-05-01 10:00:00'),
    ('Reef-Safe Sunscreen SPF 50',              6,  16.99,  90, '2023-05-01 10:00:00'),
    ('Vitamin D3 + K2 — 60 Softgels',          6,  18.50,  45, '2023-07-01 10:00:00'),
    ('Collagen Peptides Powder — 500g',         6,  38.00,   3, '2023-07-01 10:00:00');


-- =============================================================
-- SEED DATA — ORDERS
-- =============================================================
INSERT INTO orders (customer_id, order_date, status, total_amount) VALUES
    -- Alice (1)
    (1,  '2024-01-05 10:30:00', 'completed',   124.98),
    (1,  '2024-03-12 14:15:00', 'completed',    89.99),
    -- Mohamed (2)
    (2,  '2024-01-18 09:00:00', 'completed',    34.99),
    (2,  '2024-04-02 11:45:00', 'cancelled',    75.00),
    -- Sofia (3)
    (3,  '2024-01-22 16:00:00', 'completed',   164.97),
    (3,  '2024-06-14 13:20:00', 'processing',   45.00),
    -- Yuki (4)
    (4,  '2024-02-08 08:10:00', 'completed',    59.99),
    (4,  '2024-05-30 17:00:00', 'completed',    93.99),
    -- Lars (5)
    (5,  '2024-02-14 12:00:00', 'completed',   119.00),
    (5,  '2024-07-01 09:30:00', 'pending',      19.99),
    -- Priya (6)
    (6,  '2024-02-20 15:45:00', 'completed',    84.99),
    (6,  '2024-08-11 10:05:00', 'refunded',     49.99),
    -- James (7)
    (7,  '2024-03-01 11:00:00', 'completed',    44.99),
    -- Claudia (8)
    (8,  '2024-03-08 13:30:00', 'completed',   209.98),
    (8,  '2024-06-25 16:10:00', 'processing',   38.00),
    -- Alejandro (9)
    (9,  '2024-03-15 09:55:00', 'completed',    57.50),
    -- Mei (10)
    (10, '2024-04-10 14:00:00', 'completed',   149.97),
    (10, '2024-07-22 11:25:00', 'completed',    22.00),
    -- Fatima (11)
    (11, '2024-04-18 10:20:00', 'cancelled',    85.00),
    -- David (12)
    (12, '2024-05-02 08:45:00', 'completed',    74.98),
    -- Amara (13)
    (13, '2024-05-16 13:00:00', 'completed',    29.99),
    -- Olga (14)
    (14, '2024-05-28 15:30:00', 'completed',    57.49),
    -- Noah (15)
    (15, '2024-06-07 10:00:00', 'completed',   110.98),
    (15, '2024-08-01 09:00:00', 'pending',      24.99),
    -- Mohamed again (2) — to give a customer with 3 orders for analysis
    (2,  '2024-08-15 14:00:00', 'completed',    59.98);


-- =============================================================
-- SEED DATA — ORDER ITEMS
-- =============================================================
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    -- Order 1 (Alice) — headphones + hub
    (1,  1,  1,  89.99),
    (1,  2,  1,  34.99),
    -- Order 2 (Alice) — headphones
    (2,  1,  1,  89.99),
    -- Order 3 (Mohamed) — hub
    (3,  2,  1,  34.99),
    -- Order 4 (Mohamed, cancelled) — rain jacket
    (4,  9,  1,  75.00),
    -- Order 5 (Sofia) — keyboard + 2x python book + headphones
    (5,  3,  1, 119.00),
    (5,  7,  1,  29.99),
    (5,  1,  1,  89.99),    -- note: discounted in this order (she paid 164.97 total — realistic)
    -- Order 6 (Sofia, processing) — data-intensive applications book
    (6,  5,  1,  45.00),
    -- Order 7 (Yuki) — bluetooth speaker
    (7,  4,  1,  59.99),
    -- Order 8 (Yuki) — pragmatic programmer + running socks
    (8,  6,  1,  39.99),
    (8,  8,  3,  18.00),
    -- Order 9 (Lars) — keyboard
    (9,  3,  1, 119.00),
    -- Order 10 (Lars, pending) — resistance bands
    (10, 15, 1,  19.99),
    -- Order 11 (Priya) — cast iron skillet + bamboo cutting board
    (11, 13, 1,  49.99),
    (11, 12, 1,  24.99),
    -- Order 12 (Priya, refunded) — cast iron skillet
    (12, 13, 1,  49.99),
    -- Order 13 (James) — vitamin D3 + reef-safe sunscreen
    (13, 19, 1,  18.50),
    (13, 18, 1,  16.99),
    -- Order 14 (Claudia) — headphones + keyboard
    (14, 1,  1,  89.99),
    (14, 3,  1, 119.00),
    -- Order 15 (Claudia, processing) — collagen powder
    (15, 20, 1,  38.00),
    -- Order 16 (Alejandro) — french press + socks
    (16, 11, 1,  28.50),
    (16, 8,  1,  18.00),
    -- Order 17 (Mei) — keyboard + socks + sunscreen
    (17, 3,  1, 119.00),
    (17, 8,  1,  18.00),
    (17, 18, 1,  16.99),
    -- Order 18 (Mei) — organic t-shirt
    (18, 10, 1,  22.00),
    -- Order 19 (Fatima, cancelled) — running vest
    (19, 16, 1,  85.00),
    -- Order 20 (David) — magnesium + vitamin D3
    (20, 17, 1,  22.00),
    (20, 19, 1,  18.50),
    -- Order 21 (Amara) — python book
    (21, 7,  1,  29.99),
    -- Order 22 (Olga) — french press + sunscreen
    (22, 11, 1,  28.50),
    (22, 18, 1,  16.99),
    -- Order 23 (Noah) — bluetooth speaker + foam roller
    (23, 4,  1,  59.99),
    (23, 14, 1,  27.00),
    -- Order 24 (Noah, pending) — bamboo cutting board
    (24, 12, 1,  24.99),
    -- Order 25 (Mohamed) — bluetooth speaker + sunscreen
    (25, 4,  1,  59.99),
    (25, 18, 1,  16.99);


-- =============================================================
-- CONFIRMATION
-- =============================================================
DO $$
BEGIN
    RAISE NOTICE '========================================================';
    RAISE NOTICE 'Lab database setup complete.';
    RAISE NOTICE 'Tables created: categories, customers, products, orders, order_items';
    RAISE NOTICE 'Run \\dt to verify all tables. Run \\d <table_name> to inspect columns.';
    RAISE NOTICE '========================================================';
END $$;
