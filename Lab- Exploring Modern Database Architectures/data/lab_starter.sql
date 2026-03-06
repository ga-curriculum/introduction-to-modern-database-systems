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
-- =============================================================


-- ---------------------------------------------------------------
-- TASK 1 — Explore the Schema
-- ---------------------------------------------------------------
-- List all tables in the public schema.
-- Expected: 5 table names

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 2 — Inspect a Table's Columns
-- ---------------------------------------------------------------
-- Show the column names, data types, and nullable status
-- for the 'orders' table.

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 3 — Find All Foreign Key Relationships
-- ---------------------------------------------------------------
-- Query information_schema to list every foreign key in the database.
-- Show: source table, source column, target table, target column.

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 4 — Basic SELECT
-- ---------------------------------------------------------------
-- Retrieve all customers who signed up after 2023-04-01.
-- Show: full_name, email, country, signup_date
-- Order by signup_date ascending.

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 5 — Aggregate Query
-- ---------------------------------------------------------------
-- How many orders does each customer have?
-- Show: customer full_name, total number of orders.
-- Order by total orders descending.

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 6 — JOIN Across Three Tables
-- ---------------------------------------------------------------
-- List every product that has been ordered at least once.
-- Show: product name, category name, total quantity sold.
-- Order by total quantity sold descending.

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 7 — Revenue per Order
-- ---------------------------------------------------------------
-- Calculate the total revenue for each order.
-- Show: order_id, customer full_name, order_date, order total (sum of quantity * unit_price).
-- Order by order total descending.

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 8 — Filter by Status
-- ---------------------------------------------------------------
-- List all orders that are currently 'pending' or 'shipped'.
-- Show: order_id, customer full_name, order_date, status.

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 9 — Products Never Ordered
-- ---------------------------------------------------------------
-- Which products have never appeared in any order?
-- Hint: use a LEFT JOIN and filter for NULLs.

-- YOUR QUERY HERE:




-- ---------------------------------------------------------------
-- TASK 10 — Reflection Query (open-ended)
-- ---------------------------------------------------------------
-- Write ONE query of your own that answers a business question
-- you find interesting about this dataset.
-- Comment above your query explaining what question you're answering.

-- BUSINESS QUESTION:


-- YOUR QUERY HERE:


