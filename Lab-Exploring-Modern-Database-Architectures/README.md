# Lab: Exploring Modern Database Architectures

**Module:** 1 — Introduction to Modern Database Systems
**Estimated Time:** 60 minutes
**Tools Required:** PostgreSQL (psql or any GUI client), a text editor

---

## Overview

In this lab, you will connect to a PostgreSQL database containing a realistic e-commerce schema and practice the core SQL skills that underpin everything you will build in this course. You will then compare the relational model against a MongoDB document equivalent — the same data, modeled in two fundamentally different ways — and reflect on what each approach makes easy and what it makes hard.

---

## Learning Objectives

By completing this lab, you'll be able to:

- Navigate a multi-table PostgreSQL schema using `psql` and information schema queries.
- Write SQL queries involving joins, aggregations, and filters across a normalized e-commerce dataset.
- Compare a relational schema with a document-oriented MongoDB equivalent and identify structural trade-offs.

---

## Setup

**Step 1:** Open your terminal and navigate to the lab's `data/` folder.

**Step 2:** Run the schema and seed script to create all tables and populate them with sample data:

```bash
# Create the database (if it doesn't exist yet)
createdb lab_module1

# Run the schema and seed script
psql -U your_username -d lab_module1 -f schema_and_seed.sql
```

You should see a series of `CREATE TABLE`, `INSERT`, and index creation messages followed by a confirmation notice.

**Step 3:** Connect to the database:

```bash
psql -U your_username -d lab_module1
```

**Step 4:** Verify the setup:

```sql
\dt
-- You should see: categories, customers, order_items, orders, products
```

---

## Part 1: Exploring the Relational Schema

Work through the following tasks in order. Write your queries in `lab_starter.sql` and copy your completed queries into `outputs/my_answers.md`.

---

**Task 1 — Schema Exploration**

List all tables in the database and the number of rows in each. Use the `information_schema` to find the tables, then use `COUNT(*)` for the row counts.

*Hint: You can use a series of SELECT COUNT(\*) queries, one per table.*

---

**Task 2 — Products and Categories**

Show all products along with their category name. Your result should include the product name, category name, price, and stock quantity — ordered by category name, then by product name.

---

**Task 3 — Order Status Summary**

Count the number of orders grouped by status. Order your results from most to least common status.

---

**Task 4 — Top 5 Customers by Spending**

Find the five customers who have spent the most in total. Show their full name, country, and total amount spent. Round the total to two decimal places.

---

**Task 5 — Orders with Customer Details**

Show all orders placed in 2024, including the customer's full name, the order date, and the order's total amount. Order by order date descending.

---

**Task 6 — Low Stock Alert**

Find all products where the stock quantity is below 20 units. Show the product name, category name, price, and current stock. Order by stock quantity ascending (lowest first).

---

**Task 7 — Average Order Value by Country**

Calculate the average order value grouped by the customer's country. Include only countries where at least 2 orders have been placed. Round to two decimal places and order by average order value descending.

---

**Task 8 — Customers Who Have Never Ordered**

Find all customers who have never placed an order. Show their full name, email, and the date they registered (`created_at`). Use either a `LEFT JOIN` or a `NOT EXISTS` subquery.

---

**Task 9 — Monthly Revenue Trend**

Show total revenue by month for all orders with status `'completed'`. Use `date_trunc` to group by month. Display the month and total revenue, ordered chronologically.

---

**Task 10 — Reflection Query (Open-Ended)**

Write one query of your own that answers a business question you find interesting about this dataset. Comment above your query explaining the business question you are answering.

---

## Part 2: Comparing SQL and Document Models

Open the file `data/ecommerce_mongodb.json`. This file contains the same e-commerce data represented as MongoDB documents.

Read through the five documents and then answer the following questions in `outputs/my_answers.md`:

**Question 1:** In the SQL schema, order items are stored in a separate `order_items` table. In the MongoDB document, items are embedded as an array inside the order document. What are the advantages and disadvantages of each approach?

**Question 2:** The last MongoDB document includes extra fields (`loyalty_points`, `promo_code`) that don't exist in the SQL schema. How would you add these fields to the PostgreSQL schema, and what would you need to decide before doing so?

**Question 3:** If you needed to find all orders placed by a customer named "Sofia Martins," which system makes that query simpler, and why?

---

## Part 3: AI Reflection

See the AI Reflection section in `outputs/my_answers.md` for a guided prompt to explore with an AI assistant.

---

## Deliverables

Save your completed answers in `outputs/my_answers.md`:

- [ ] SQL queries for Tasks 1 through 9 with results
- [ ] Your own business question and query for Task 10
- [ ] Written answers to the three Part 2 comparison questions
- [ ] AI Reflection summary (3–5 sentences)
- [ ] Final Reflection (three open-ended responses)

---

## Stretch Goal (Optional)

Write a query using a **window function** to rank customers by their total spending within each country. Use `RANK() OVER (PARTITION BY country ORDER BY total_spent DESC)`. Show each customer's name, country, total spending, and their rank within their country.

This pattern — ranking within groups — is extremely common in business reporting. It is worth practicing even if you haven't seen window functions before; try it and see if you can make it work.
