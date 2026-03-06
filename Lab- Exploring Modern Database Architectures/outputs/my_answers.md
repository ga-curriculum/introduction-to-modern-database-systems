# Lab Answers: Exploring Modern Database Architectures

**Name:**  
**Date:**  
**Module:** 1 — Introduction to Modern Database Systems

---

## Task 1 — Explore the Schema

**Query:**

```sql
-- paste your query here
```

**Output / Result:**

```
-- paste your results here
```

---

## Task 2 — Inspect a Table's Columns

**Query:**

```sql
-- paste your query here
```

**Output / Result:**

```
-- paste your results here
```

---

## Task 3 — Find All Foreign Key Relationships

**Query:**

```sql
-- paste your query here
```

**Output / Result:**

```
-- paste your results here
```

**Sketch the relationship diagram below (use text or ASCII art):**

```
customers
    |
    └── orders
            |
            └── order_items ──── products
                                     |
                                 categories
```

*Edit the diagram above if your findings differ.*

---

## Task 4 — Basic SELECT

**Query:**

```sql
-- paste your query here
```

**Output / Result:**

```
-- paste your results here
```

---

## Task 5 — Aggregate Query

**Query:**

```sql
-- paste your query here
```

**Output / Result:**

```
-- paste your results here
```

---

## Task 6 — JOIN Across Three Tables

**Query:**

```sql
-- paste your query here
```

**Output / Result:**

```
-- paste your results here
```

---

## Task 7 — Revenue per Order

**Query:**

```sql
-- paste your query here
```

**Output / Result:**

```
-- paste your results here
```

---

## Task 8 — Filter by Status

**Query:**

```sql
-- paste your query here
```

**Output / Result:**

```
-- paste your results here
```

---

## Task 9 — Products Never Ordered

**Query:**

```sql
-- paste your query here
```

**Output / Result:**

```
-- paste your results here
```

**Why does a LEFT JOIN work here when a regular JOIN would not?**

> Your answer:

---

## Task 10 — Reflection Query

**Business question I chose to answer:**

> Your question:

**Query:**

```sql
-- paste your query here
```

**Output / Result:**

```
-- paste your results here
```

**What does this tell you about the business?**

> Your answer:

---

## Part 2 — Comparing Relational and Document Models

Open `data/orders_mongodb_equivalent.json` and compare it with what you queried from PostgreSQL.

**1. What data is stored differently in the MongoDB document vs the relational tables?**

> Your answer:

**2. In the JSON document, customer details are embedded inside the order. In PostgreSQL, they live in a separate `customers` table. What are the trade-offs of each approach?**

> Your answer:

**3. Look at document `ord_0008`. It has two extra fields that don't exist in the PostgreSQL schema (`notes` and `loyalty_points_earned`). Could you add these to the relational database? What would it take?**

> Your answer:

**4. Based on everything you have observed today — when would you choose PostgreSQL, and when would you choose MongoDB?**

> Your answer:

---

## AI Reflection

Use an AI assistant of your choice and ask:

> *"What are the main structural differences between a relational database schema and a MongoDB document model, and what are the practical trade-offs of each?"*

**Summarise the response in your own words (3–5 sentences):**

> Your summary:

**Did anything in the AI response surprise you or challenge what you learned today?**

> Your answer:

---

## Final Reflection

**One thing that clicked for you in this lab:**

>

**One thing you are still unsure about:**

>

**One question you want to bring to the next class:**

>
