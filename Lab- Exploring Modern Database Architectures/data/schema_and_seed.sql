-- =============================================================
-- Lab: Exploring Modern Database Architectures
-- Module 1 — Introduction to Modern Database Systems
-- Database Management with AI Integration | General Assembly
-- =============================================================
-- This script creates and populates a sample e-commerce schema
-- in PostgreSQL. Run this file to set up your lab environment.
-- =============================================================

-- Drop tables if they already exist (safe re-run)
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

-- -------------------------------------------------------------
-- 1. CUSTOMERS
-- -------------------------------------------------------------
CREATE TABLE customers (
    customer_id   SERIAL PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(150) UNIQUE NOT NULL,
    country       VARCHAR(60)  NOT NULL,
    signup_date   DATE         NOT NULL
);

-- -------------------------------------------------------------
-- 2. CATEGORIES
-- -------------------------------------------------------------
CREATE TABLE categories (
    category_id   SERIAL PRIMARY KEY,
    name          VARCHAR(80) NOT NULL,
    description   TEXT
);

-- -------------------------------------------------------------
-- 3. PRODUCTS
-- -------------------------------------------------------------
CREATE TABLE products (
    product_id    SERIAL PRIMARY KEY,
    category_id   INT          NOT NULL REFERENCES categories(category_id),
    name          VARCHAR(150) NOT NULL,
    unit_price    NUMERIC(10,2) NOT NULL,
    stock_qty     INT           NOT NULL DEFAULT 0
);

-- -------------------------------------------------------------
-- 4. ORDERS
-- -------------------------------------------------------------
CREATE TABLE orders (
    order_id      SERIAL PRIMARY KEY,
    customer_id   INT          NOT NULL REFERENCES customers(customer_id),
    order_date    DATE         NOT NULL,
    status        VARCHAR(20)  NOT NULL CHECK (status IN ('pending','shipped','delivered','cancelled'))
);

-- -------------------------------------------------------------
-- 5. ORDER_ITEMS
-- -------------------------------------------------------------
CREATE TABLE order_items (
    item_id       SERIAL PRIMARY KEY,
    order_id      INT           NOT NULL REFERENCES orders(order_id),
    product_id    INT           NOT NULL REFERENCES products(product_id),
    quantity      INT           NOT NULL CHECK (quantity > 0),
    unit_price    NUMERIC(10,2) NOT NULL
);

-- =============================================================
-- SEED DATA
-- =============================================================

INSERT INTO customers (full_name, email, country, signup_date) VALUES
    ('Ana Costa',       'ana.costa@email.com',      'Portugal',      '2023-01-15'),
    ('Miguel Ferreira', 'miguel.f@email.com',       'Portugal',      '2023-02-20'),
    ('Sofia Mendes',    'sofia.mendes@email.com',   'Brazil',        '2023-03-05'),
    ('James Carter',    'james.c@email.com',        'United Kingdom','2023-03-18'),
    ('Lena Bauer',      'lena.bauer@email.com',     'Germany',       '2023-04-02'),
    ('Ravi Patel',      'ravi.patel@email.com',     'India',         '2023-04-14'),
    ('Chloe Dupont',    'chloe.dupont@email.com',   'France',        '2023-05-01'),
    ('Tomás Alves',     'tomas.alves@email.com',    'Portugal',      '2023-05-22'),
    ('Yuki Tanaka',     'yuki.tanaka@email.com',    'Japan',         '2023-06-08'),
    ('Amara Osei',      'amara.osei@email.com',     'Ghana',         '2023-06-30');

INSERT INTO categories (name, description) VALUES
    ('Laptops',      'Portable computing devices for work and study'),
    ('Peripherals',  'Keyboards, mice, monitors, and accessories'),
    ('Storage',      'SSDs, HDDs, and external drives'),
    ('Networking',   'Routers, switches, and cables'),
    ('Software',     'Licences and subscriptions');

INSERT INTO products (category_id, name, unit_price, stock_qty) VALUES
    (1, 'ProBook 14 Laptop',         899.99,  45),
    (1, 'UltraSlim 13 Laptop',      1199.00,  28),
    (2, 'MechKey Pro Keyboard',       79.99, 120),
    (2, 'PrecisionMouse X500',        49.99, 200),
    (2, '27-inch 4K Monitor',        349.99,  35),
    (3, '1TB NVMe SSD',              109.99,  90),
    (3, '2TB External HDD',           69.99,  60),
    (4, 'WiFi 6 Router',             129.99,  40),
    (4, '5-Port Gigabit Switch',      39.99,  75),
    (5, 'Office Suite Annual Plan',   89.99, 999);

INSERT INTO orders (customer_id, order_date, status) VALUES
    (1,  '2023-07-01', 'delivered'),
    (2,  '2023-07-03', 'delivered'),
    (3,  '2023-07-05', 'shipped'),
    (4,  '2023-07-08', 'delivered'),
    (5,  '2023-07-10', 'pending'),
    (1,  '2023-07-12', 'delivered'),
    (6,  '2023-07-15', 'cancelled'),
    (7,  '2023-07-18', 'delivered'),
    (8,  '2023-07-20', 'shipped'),
    (9,  '2023-07-22', 'delivered'),
    (10, '2023-07-25', 'pending'),
    (2,  '2023-08-01', 'delivered'),
    (3,  '2023-08-04', 'delivered'),
    (4,  '2023-08-09', 'shipped'),
    (5,  '2023-08-12', 'delivered');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (1,  1, 1, 899.99),
    (1,  3, 1,  79.99),
    (2,  4, 2,  49.99),
    (2,  6, 1, 109.99),
    (3,  2, 1,1199.00),
    (4,  5, 1, 349.99),
    (4,  4, 1,  49.99),
    (5,  7, 2,  69.99),
    (6,  8, 1, 129.99),
    (6,  9, 1,  39.99),
    (7,  10,1,  89.99),
    (8,  1, 1, 899.99),
    (8,  6, 1, 109.99),
    (9,  3, 1,  79.99),
    (10, 4, 3,  49.99),
    (11, 5, 1, 349.99),
    (12, 2, 1,1199.00),
    (13, 7, 1,  69.99),
    (13, 9, 2,  39.99),
    (14, 1, 1, 899.99),
    (14, 3, 1,  79.99),
    (15, 6, 2, 109.99),
    (15, 8, 1, 129.99);
