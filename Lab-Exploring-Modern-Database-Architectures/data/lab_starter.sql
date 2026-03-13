-- =============================================================
-- Lab: Exploring Modern Database Architectures
-- Student Starter File
-- Module 1 — Introduction to Modern Database Systems
-- Database Management with AI Integration | General Assembly
-- =============================================================
-- Instructions:
--   Work through each task in order.
--   Write your query below each task prompt.
--   Save your answers — you will copy them into outputs/my_answers.md
--
-- Before starting: make sure you have run schema_and_seed.sql
--   psql -U your_username -d lab_module1 -f schema_and_seed.sql
-- =============================================================


-- ---------------------------------------------------------------
-- TASK 1 — Schema Exploration
-- ---------------------------------------------------------------
-- List all tables in the public schema and the number of rows in each.
-- Expected: 5 rows — one per table, with a row count for each.
--
-- Hint: Use information_schema.tables to find table names,
--       then write a SELECT COUNT(*) for each table.

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 2 — Products and Categories
-- ---------------------------------------------------------------
-- Show all products along with their category name.
-- Include: product name, category name, price, stock_qty
-- Order by category name ascending, then product name ascending.
-- Expected: 20 rows

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 3 — Order Status Summary
-- ---------------------------------------------------------------
-- Count the number of orders grouped by status.
-- Order by count descending (most common status first).
-- Expected: 5 rows (one per status)

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 4 — Top 5 Customers by Spending
-- ---------------------------------------------------------------
-- Find the five customers who have spent the most in total
-- across all their orders (any status).
-- Show: full name (first + last), country, total_spent (rounded to 2 decimal places)
-- Order by total_spent descending.
-- Expected: 5 rows

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 5 — Orders with Customer Details (2024 Only)
-- ---------------------------------------------------------------
-- Show all orders placed in 2024, including:
--   - Customer's full name (first_name || ' ' || last_name)
--   - Order date
--   - Order total amount
-- Order by order_date descending (most recent first).

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 6 — Low Stock Alert
-- ---------------------------------------------------------------
-- Find all products where stock_qty is less than 20 units.
-- Show: product name, category name, price, stock_qty
-- Order by stock_qty ascending (lowest stock first).
-- Expected: ~6 rows

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 7 — Average Order Value by Country
-- ---------------------------------------------------------------
-- Calculate the average order value grouped by customer country.
-- Include only countries where at least 2 orders have been placed.
-- Show: country, order_count, avg_order_value (rounded to 2 decimal places)
-- Order by avg_order_value descending.

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 8 — Customers Who Have Never Ordered
-- ---------------------------------------------------------------
-- Find all customers who have never placed an order.
-- Show: full name, email, created_at
-- Order by created_at ascending.
--
-- Use either a LEFT JOIN with a NULL check,
-- or a NOT EXISTS / NOT IN subquery.

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 9 — Monthly Revenue Trend
-- ---------------------------------------------------------------
-- Show total revenue by month for orders with status = 'completed'.
-- Use date_trunc('month', order_date) to group by month.
-- Show: month (as YYYY-MM), total_revenue (rounded to 2 decimal places)
-- Order by month ascending (chronological).

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 10 — Reflection Query (Open-Ended)
-- ---------------------------------------------------------------
-- Write ONE query of your own that answers a business question
-- you find interesting about this dataset.
--
-- Ideas (pick one or invent your own):
--   - Which product has generated the most revenue?
--   - What is the repeat purchase rate (customers with more than 1 order)?
--   - What percentage of orders by country have been cancelled?
--   - Which category has the highest average product price?

-- BUSINESS QUESTION:

-- YOUR QUERY HERE:
