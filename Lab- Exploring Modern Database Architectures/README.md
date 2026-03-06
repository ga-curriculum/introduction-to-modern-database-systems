# Lab: Exploring Modern Database Architectures

In this lab, you will apply the **foundational concepts from Module 1** by connecting to a live PostgreSQL instance, exploring its schema, running analytical queries, and comparing the relational model to an equivalent MongoDB document structure.

This is a hands-on investigation — not a guided tutorial. You will read the data, ask questions of it, and document what you find. The goal is to build **genuine intuition** about how relational databases are structured and where their boundaries are.

---

## What This Lab Is About

You will work with a realistic **e-commerce database** containing five related tables: customers, orders, order items, products, and categories. Using SQL, you will map the schema, explore relationships, and answer business questions. You will then open an equivalent JSON file that represents the same data as MongoDB documents, and compare the two models directly.

By the end, you should be able to look at a dataset and confidently reason about *why* it was structured the way it was — and whether a different model might have served better.

> 💡 **Key principle:** There is no single right answer in database design. Every structure reflects a set of choices and trade-offs. Your job today is to *see* those trade-offs clearly.

---

## Lab Objectives

By completing this lab, you will be able to:

- Navigate a PostgreSQL instance and read schema metadata using `information_schema`
- Identify tables, columns, data types, and foreign key relationships
- Write SQL queries to join, filter, aggregate, and analyse relational data
- Describe the structural difference between a relational schema and a MongoDB document
- Articulate the practical trade-offs between the two models for a given use case

---

## Project Structure

```text
lab-m1-exploring-database-architectures/
│
├── data/
│   ├── schema_and_seed.sql              ← Run this first to set up your database
│   ├── lab_starter.sql                  ← Your working file for SQL tasks
│   └── orders_mongodb_equivalent.json   ← MongoDB document comparison data
│
├── outputs/
│   └── my_answers.md                    ← Document your queries and findings here
│
├── solutions/
│   └── lab_solution.sql                 ← Instructor reference (do not open until done)
│
└── README.md
```

### Folder Descriptions

**data/**
Contains all input files for the lab. The seed SQL file creates and populates the database. The starter file is where you write your queries. The JSON file is used for the comparison exercise in Part 2. Do not modify the seed or JSON files.

**outputs/**
Your working document. Copy your queries and results into `my_answers.md` as you go. This is what you submit at the end.

**solutions/**
Contains the instructor solution file. Only open this after you have completed all tasks and want to compare your approach.

---

## Prerequisites

Before starting, confirm you have the following in place:

- [ ] PostgreSQL installed locally **or** access to a cloud PostgreSQL instance (provided by your instructor)
- [ ] A SQL client: `psql` (terminal), TablePlus, DBeaver, or pgAdmin
- [ ] Git installed and a GitHub account configured
- [ ] The repository cloned to your local machine

---

## Setup: Load the Database

Run the seed file to create the schema and populate it with data.

**Using psql (terminal):**

```bash
psql -U your_username -d your_database -f data/schema_and_seed.sql
```

**Using a GUI client (TablePlus / DBeaver / pgAdmin):**

1. Open your connection to the PostgreSQL instance
2. Open a new query window
3. Copy and paste the contents of `data/schema_and_seed.sql`
4. Run the entire script

**Verify the setup worked:**

```sql
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;
```

You should see 5 tables: `categories`, `customers`, `order_items`, `orders`, `products`.

---

## How to Work Through the Lab

Follow the steps in order. Do not skip ahead.

After completing each SQL task, copy your query and its output into `outputs/my_answers.md` before moving to the next task.

### Part 1 — SQL Exploration (Tasks 1–10)

Open `data/lab_starter.sql` in your SQL client. The file contains 10 tasks with clear prompts. Work through each one.

#### Task 1 — Explore the Schema

List all tables in the public schema.

*Hint: query `information_schema.tables` filtering on `table_schema = 'public'`.*

---

#### Task 2 — Inspect a Table's Columns

Show the column names, data types, and nullable status for the `orders` table.

*Hint: query `information_schema.columns` filtering on `table_name = 'orders'`.*

---

#### Task 3 — Find All Foreign Key Relationships

Query `information_schema` to list every foreign key in the database.

Show: source table, source column, target table, target column.

After writing this query, sketch a simple diagram of the relationships in your answers file — even a rough text version is fine. This is the ER diagram, reconstructed from the data itself.

*Hint: join `table_constraints`, `key_column_usage`, and `constraint_column_usage` filtering on `constraint_type = 'FOREIGN KEY'`.*

---

#### Task 4 — Basic SELECT

Retrieve all customers who signed up after `2023-04-01`.

Show: `full_name`, `email`, `country`, `signup_date`. Order by signup date ascending.

---

#### Task 5 — Aggregate Query

How many orders does each customer have?

Show: customer `full_name`, total number of orders. Order by total orders descending.

> ⚠️ Include customers who have placed zero orders. Think carefully about which JOIN type achieves this.

---

#### Task 6 — JOIN Across Three Tables

List every product that has been ordered at least once.

Show: product name, category name, total quantity sold. Order by total quantity sold descending.

---

#### Task 7 — Revenue per Order

Calculate the total revenue for each order.

Show: `order_id`, customer `full_name`, `order_date`, order total. Order by order total descending.

*Order total = sum of `quantity × unit_price` across all items in that order.*

---

#### Task 8 — Filter by Status

List all orders that are currently `pending` or `shipped`.

Show: `order_id`, customer `full_name`, `order_date`, `status`.

---

#### Task 9 — Products Never Ordered

Which products have never appeared in any order?

*Hint: LEFT JOIN and filter for NULL.*

In your answers file, explain why a regular `INNER JOIN` would not work here.

---

#### Task 10 — Reflection Query (Open-Ended)

Write one query of your own that answers a business question you find interesting.

Document the question above your query and explain what the result tells you about the business.

---

### Part 2 — Comparing Relational and Document Models

Open `data/orders_mongodb_equivalent.json` in your text editor or code editor. This file contains the same orders data — but structured as MongoDB documents.

Read through the documents carefully, then answer the four comparison questions in `outputs/my_answers.md`.

The questions ask you to think about:

- What is structurally different between the two models
- The trade-offs of embedding vs normalising data
- How schema flexibility (or lack of it) affects what you can store
- When you would choose one model over the other

Take your time here. This is the most important conceptual work of the lab.

---

## AI Reflection Prompt

Before submitting, use an AI assistant of your choice and ask:

> *"What are the main structural differences between a relational database schema and a MongoDB document model, and what are the practical trade-offs of each?"*

Reflect on the response in `outputs/my_answers.md`. Specifically:

- Summarise the AI's answer in your own words
- Note anything that surprised you or challenged what you discovered in the lab
- Identify one thing the AI said that you can now validate from your own experience with the data

---

## Version Control and Submission

From your project root directory, commit and push your completed work:

```bash
git init
git add .
git commit -m "M1 Lab: Exploring Modern Database Architectures"
```

Create a new repository on GitHub, then push:

```bash
git branch -M main
git remote add origin <your-repo-url>
git push -u origin main
```

Submit the GitHub repository URL via the course platform.

---

## Tips for Success

- Run the seed script before anything else — if it fails, check your connection details
- Read the task prompt carefully before writing any SQL — understand what you are being asked before you type
- If a JOIN is not returning what you expect, `SELECT *` from each table first to understand the raw data
- Your `my_answers.md` is your deliverable — keep it updated as you go, not all at once at the end
- The comparison questions in Part 2 have no single correct answer — demonstrate that you have thought carefully about the trade-offs

---

## Deliverables

Your final submission must include:

- [ ] A completed `outputs/my_answers.md` with all 10 SQL tasks answered (query + output)
- [ ] The four Part 2 comparison questions answered in writing
- [ ] The AI reflection completed in your own words
- [ ] A final reflection (one thing that clicked, one thing still unclear, one question for class)
- [ ] All files committed and pushed to a GitHub repository

---

## Additional Resources

- [PostgreSQL Documentation — information_schema](https://www.postgresql.org/docs/current/information-schema.html)
- [PostgreSQL Documentation — Joins](https://www.postgresql.org/docs/current/tutorial-join.html)
- [PostgreSQL Documentation — Aggregate Functions](https://www.postgresql.org/docs/current/functions-aggregate.html)
- [MongoDB — Document Model Overview](https://www.mongodb.com/docs/manual/core/document/)
- [Designing Data-Intensive Applications — Chapter 2: Data Models and Query Languages](https://dataintensive.net/)
- [Use the Index, Luke — Index Basics](https://use-the-index-luke.com/sql/anatomy)
