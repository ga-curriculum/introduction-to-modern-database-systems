# Module 1: Introduction to Modern Database Systems

**Session Time:** 120 minutes

---

## Prerequisites

* Solid SQL fundamentals (SELECT, WHERE, JOIN, GROUP BY)
* Basic command-line / terminal comfort
* Familiarity with cloud concepts (what a server is, what a service is)
* A GitHub account and Git installed locally

---

## Table of Contents

1. [What Is a Modern Database System?](#1-what-is-a-modern-database-system)
2. [The Three Database Families](#2-the-three-database-families)
3. [Relational Databases — Structure and Strengths](#3-relational-databases--structure-and-strengths)
4. [Non-Relational Databases — Flexibility at Scale](#4-non-relational-databases--flexibility-at-scale)
5. [Distributed Databases — Thinking Beyond One Machine](#5-distributed-databases--thinking-beyond-one-machine)
6. [How Modern Architectures Support Scalability, Performance & Reliability](#6-how-modern-architectures-support-scalability-performance--reliability)
7. [Wrap-Up Reflection](#wrap-up-reflection)
8. [Resources](#resources)

---

## Learning Objectives

By the end of this module, you'll be able to:

- Explain the core concepts and components of modern database systems
- Compare relational, non-relational, and distributed databases in terms of structure and use cases
- Evaluate how modern architectures support scalability, performance, and reliability

---

## What You Will Learn

Databases are the backbone of every data-driven organisation — from the e-commerce platform processing your orders, to the bank tracking your transactions, to the recommendation engine suggesting your next show. But the word *"database"* no longer means a single thing.

In this module you will build a **mental map of the modern database landscape**: where relational systems still reign, where NoSQL thrives, and why distributed architectures exist. By the end, you will be able to look at a system requirement and confidently reason about which category of database belongs there.

> 💡 **Big idea:** There is no single best database. Every choice is a trade-off — and knowing *why* to choose is the skill that separates a data engineer from a data entry clerk.

---

## 1. What Is a Modern Database System?

### A Brief History in 60 Seconds

```mermaid
timeline
    title The Evolution of Databases
    1960s : Flat-file & hierarchical systems
          : Data stored in simple files, hard to query
    1970s : Relational model invented (Edgar Codd)
          : SQL born — tables, rows, columns
    1990s : Client-server RDBMS dominates
          : Oracle, SQL Server, MySQL go mainstream
    2000s : The Web explodes — scale changes everything
          : Google and Amazon invent new paradigms
    2010s : NoSQL movement rises
          : MongoDB, Cassandra, Redis go mainstream
    2020s : Cloud-native & AI-integrated systems
          : Managed services, vector DBs, serverless
```

For decades, the relational model (think MySQL, PostgreSQL, Oracle) was *the* database. It was organised, consistent, and safe. Then the internet happened. Suddenly you needed to store billions of user profiles, serve millions of concurrent requests, and keep data in 12 data centres at once.

The database world responded by diversifying. Today a single product — say, Instagram — might use:

| Need | Database Used |
|------|--------------|
| User accounts & relationships | PostgreSQL (relational) |
| Session tokens | Redis (key-value) |
| Activity feeds | Cassandra (columnar NoSQL) |
| Media metadata | MongoDB (document) |
| Search index | Elasticsearch (full-text) |

**Modern** database engineering means knowing *all* of these options.

---

### The Core Components of Any Database System

Regardless of type, every database system has the same fundamental anatomy:

```mermaid
graph TD
    A[📱 Application / Client] -->|Query / Request| B[Query Engine]
    B --> C[Storage Engine]
    C --> D[(Disk / Cloud Storage)]
    B --> E[Cache Layer]
    E -->|Fast reads| A
    C --> F[Transaction Manager]
    F --> G[Lock Manager]
    C --> H[Index Manager]
    
    style A fill:#4A90D9,color:#fff
    style B fill:#E67E22,color:#fff
    style C fill:#27AE60,color:#fff
    style D fill:#8E44AD,color:#fff
    style E fill:#E74C3C,color:#fff
```

| Component | What It Does |
|-----------|-------------|
| **Query Engine** | Parses, optimises, and executes your query |
| **Storage Engine** | Manages how data is physically stored and retrieved |
| **Cache Layer** | Keeps frequently-accessed data in memory for speed |
| **Transaction Manager** | Ensures operations are atomic and consistent |
| **Index Manager** | Maintains fast lookup structures so you don't scan everything |

> 🧠 **Remember:** When you write `SELECT * FROM users WHERE id = 42`, you're talking to the *query engine*. It figures out the best way to get that row to you — ideally through an *index*, not a full table scan.

---

## 2. The Three Database Families

Modern databases belong to three broad families. Understanding these families is your first and most important conceptual tool.

```mermaid
graph LR
    DB[🗄️ Modern Databases] --> REL[🔷 Relational]
    DB --> NOREL[🔶 Non-Relational / NoSQL]
    DB --> DIST[🔴 Distributed]

    REL --> R1[PostgreSQL]
    REL --> R2[MySQL]
    REL --> R3[SQL Server]

    NOREL --> N1[Document\nMongoDB]
    NOREL --> N2[Key-Value\nRedis]
    NOREL --> N3[Columnar\nCassandra]
    NOREL --> N4[Graph\nNeo4j]

    DIST --> D1[Google Spanner]
    DIST --> D2[CockroachDB]
    DIST --> D3[Apache Cassandra]

    style REL fill:#3498DB,color:#fff
    style NOREL fill:#E67E22,color:#fff
    style DIST fill:#E74C3C,color:#fff
```

Here's the headline comparison:

| | Relational | Non-Relational (NoSQL) | Distributed |
|---|---|---|---|
| **Structure** | Tables with rows & columns | Flexible (JSON, key-value, graph…) | Varies, sharded across nodes |
| **Schema** | Fixed, enforced | Dynamic, flexible | Varies |
| **Query Language** | SQL | Proprietary (MQL, CQL…) | Varies |
| **Best for** | Structured data, transactions | Unstructured / semi-structured, speed | Global scale, fault tolerance |
| **ACID?** | Yes | Partial / configurable | Often eventually consistent |
| **Examples** | PostgreSQL, MySQL | MongoDB, Redis, Cassandra | Spanner, CockroachDB |

---

## 3. Relational Databases — Structure and Strengths

### The Core Idea: Everything Is a Table

A relational database organises data into **tables** (also called *relations*). Each table has:

- **Columns** — the attributes (e.g., `user_id`, `email`, `created_at`)
- **Rows** — individual records (e.g., one user)
- **Primary Key** — a unique identifier for each row
- **Foreign Key** — a reference to a row in another table

```mermaid
erDiagram
    USERS {
        int user_id PK
        string email
        string name
        date created_at
    }
    ORDERS {
        int order_id PK
        int user_id FK
        float total_amount
        date order_date
    }
    ORDER_ITEMS {
        int item_id PK
        int order_id FK
        string product_name
        int quantity
        float unit_price
    }

    USERS ||--o{ ORDERS : "places"
    ORDERS ||--o{ ORDER_ITEMS : "contains"
```

### ACID: The Four Guarantees

Relational databases are famous for their **ACID** properties — a set of guarantees that make transactions safe and predictable.

```mermaid
graph TB
    ACID[🔐 ACID Properties] --> A["⚛️ Atomicity\nAll-or-nothing:\nif any step fails,\nthe whole transaction rolls back"]
    ACID --> C["✅ Consistency\nEvery transaction\nleaves the DB in\na valid state"]
    ACID --> I["🔒 Isolation\nConcurrent transactions\ndon't interfere\nwith each other"]
    ACID --> D["💾 Durability\nOnce committed,\ndata survives\ncrashes & restarts"]

    style ACID fill:#2C3E50,color:#fff
    style A fill:#3498DB,color:#fff
    style C fill:#27AE60,color:#fff
    style I fill:#E67E22,color:#fff
    style D fill:#8E44AD,color:#fff
```

#### 🏦 Why ACID Matters — A Bank Transfer Example

Imagine transferring €100 from Account A to Account B:

```sql
BEGIN TRANSACTION;

UPDATE accounts SET balance = balance - 100 WHERE account_id = 'A';
UPDATE accounts SET balance = balance + 100 WHERE account_id = 'B';

COMMIT;
```

**Without ACID:** If the server crashes after the first UPDATE but before the second, Account A loses €100 and Account B gets nothing. Money disappears.

**With ACID (Atomicity):** The transaction either completes fully or rolls back completely. No partial states.

---

### When to Use a Relational Database

✅ **Use relational when:**
- Your data has a clear, stable structure
- You need transactions and consistency (banking, inventory, orders)
- You'll be running complex queries with multiple JOINs
- You need strong referential integrity (no orphaned records)

❌ **Avoid relational when:**
- Your data schema changes constantly
- You need to store millions of flexible JSON documents
- You're handling massive write throughput (millions of writes/second)
- You need global distribution across many regions

---

### 🛠️ Follow-Along: Exploring PostgreSQL Structure

Connect to your PostgreSQL instance and run these queries. Observe the schema structure:

```sql
-- List all tables in the current database
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public';

-- Examine column structure of a table
SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_name = 'your_table_name';

-- Find all foreign key relationships
SELECT
    tc.table_name AS source_table,
    kcu.column_name AS source_column,
    ccu.table_name AS target_table,
    ccu.column_name AS target_column
FROM information_schema.table_constraints AS tc
JOIN information_schema.key_column_usage AS kcu
    ON tc.constraint_name = kcu.constraint_name
JOIN information_schema.constraint_column_usage AS ccu
    ON ccu.constraint_name = tc.constraint_name
WHERE tc.constraint_type = 'FOREIGN KEY';
```

> 🔍 **What to notice:** How many tables exist? How are they connected? Can you visualise the ER diagram from just the foreign keys?

---

## 4. Non-Relational Databases — Flexibility at Scale

### Why "NoSQL" Exists

In the mid-2000s, companies like Google, Amazon, and Facebook hit a wall with relational databases. They needed to:

- Store data with no fixed schema (user-generated content)
- Write data at massive speed (millions of events/second)
- Scale horizontally across hundreds of servers

The relational model wasn't designed for this. **NoSQL** (Not Only SQL) databases were born to solve these problems — each with a different data model suited to a different problem.

---

### The Four NoSQL Families

#### 📄 Document Stores (e.g., MongoDB)

Stores data as JSON-like documents. Each document can have different fields.

```json
// User document — flexible, nested, no fixed schema
{
  "_id": "usr_12345",
  "name": "Ana Costa",
  "email": "ana@example.com",
  "preferences": {
    "theme": "dark",
    "notifications": ["email", "push"]
  },
  "tags": ["premium", "verified"],
  "last_login": "2025-10-15T09:34:00Z"
}
```

**Best for:** Content management, catalogues, user profiles, event data

---

#### 🗝️ Key-Value Stores (e.g., Redis)

The simplest model: a key maps to a value. Extremely fast.

```
SET session:user_12345  '{"cart": ["item_a", "item_b"], "expires": 3600}'
GET session:user_12345
```

**Best for:** Caching, session management, real-time leaderboards, rate limiting

---

#### 📊 Columnar / Wide-Column Stores (e.g., Cassandra)

Organises data by columns rather than rows. Designed for massive write throughput and time-series data.

```
Row Key: user_12345
  column: 2025-10-01 09:00 → { event: "login", region: "EU" }
  column: 2025-10-01 09:05 → { event: "purchase", amount: 49.99 }
  column: 2025-10-01 10:12 → { event: "logout" }
```

**Best for:** Time-series data, IoT telemetry, activity logs, analytics at scale

---

#### 🔗 Graph Databases (e.g., Neo4j)

Stores data as **nodes** (entities) and **edges** (relationships). Optimised for traversing connections.

```mermaid
graph LR
    ANA[👤 Ana] -->|FOLLOWS| MIGUEL[👤 Miguel]
    ANA -->|LIKES| POST1[📄 Post: AI Trends]
    MIGUEL -->|AUTHORED| POST1
    MIGUEL -->|FOLLOWS| SOFIA[👤 Sofia]
    SOFIA -->|LIKES| POST1

    style ANA fill:#3498DB,color:#fff
    style MIGUEL fill:#E67E22,color:#fff
    style SOFIA fill:#27AE60,color:#fff
    style POST1 fill:#8E44AD,color:#fff
```

**Best for:** Social networks, fraud detection, recommendation engines, knowledge graphs

---

### NoSQL at a Glance — Decision Guide

```mermaid
flowchart TD
    Q1{What does your data look like?}
    Q1 -->|Flexible JSON / nested| DOC[📄 Document Store\nMongoDB, Firestore]
    Q1 -->|Simple lookups by key| KV[🗝️ Key-Value\nRedis, DynamoDB]
    Q1 -->|Time-series / events| COL[📊 Columnar\nCassandra, HBase]
    Q1 -->|Highly connected entities| GR[🔗 Graph\nNeo4j, Neptune]
    Q1 -->|Structured, relational| REL[🔷 Use SQL!\nPostgreSQL, MySQL]

    style DOC fill:#E67E22,color:#fff
    style KV fill:#E74C3C,color:#fff
    style COL fill:#8E44AD,color:#fff
    style GR fill:#27AE60,color:#fff
    style REL fill:#3498DB,color:#fff
```

---

## 5. Distributed Databases — Thinking Beyond One Machine

### The Problem With One Server

A single database server has hard limits:

- **CPU** — can only process so many queries simultaneously
- **RAM** — can only keep so much data in memory
- **Disk** — can only store so much data
- **Network** — can only handle so much traffic
- **Geography** — users far away experience high latency

When your system outgrows one machine, you need to **distribute** it.

---

### The CAP Theorem — A Fundamental Trade-Off

Every distributed database must make a choice. The **CAP Theorem** says you can only guarantee **two of three** properties simultaneously:

```mermaid
graph TD
    CAP[CAP Theorem] --> C[🟢 Consistency\nAll nodes see\nthe same data\nat the same time]
    CAP --> A[🔵 Availability\nEvery request\ngets a response\n(not necessarily latest)]
    CAP --> P[🔴 Partition Tolerance\nSystem works even\nif network splits\nbetween nodes]

    C --- CP["CP Systems\ne.g. HBase, Zookeeper\n✅ C + P, ❌ A"]
    A --- AP["AP Systems\ne.g. Cassandra, CouchDB\n✅ A + P, ❌ C"]
    C --- CA["CA Systems\ne.g. Traditional RDBMS\n✅ C + A, ❌ P\n(single node only)"]

    style C fill:#27AE60,color:#fff
    style A fill:#3498DB,color:#fff
    style P fill:#E74C3C,color:#fff
    style CP fill:#8E44AD,color:#fff
    style AP fill:#E67E22,color:#fff
    style CA fill:#2C3E50,color:#fff
```

> ⚠️ **Important:** In the real world, network partitions *always* happen eventually. So the real choice is almost always between **CP** (consistency over availability) and **AP** (availability over consistency).

---

### Distribution Strategies

There are two main ways to spread data across multiple servers:

#### Replication — Copies for Speed & Reliability

```mermaid
graph LR
    W[✍️ Write] --> P[(Primary\nNode)]
    P --> R1[(Replica 1\nRead)]
    P --> R2[(Replica 2\nRead)]
    P --> R3[(Replica 3\nRead)]
    R1 --> RD1[👤 User\nEU]
    R2 --> RD2[👤 User\nUS]
    R3 --> RD3[👤 User\nASIA]

    style P fill:#E74C3C,color:#fff
    style R1 fill:#3498DB,color:#fff
    style R2 fill:#3498DB,color:#fff
    style R3 fill:#3498DB,color:#fff
```

**Replication:** Copies of the same data live on multiple nodes. Reads can go to any replica (fast, local). Writes go to primary and propagate.

**Use when:** High read load, geographic distribution, disaster recovery

---

#### Sharding — Split for Write Scale

```mermaid
graph TB
    DATA[All Data: Users A-Z] --> S1[(Shard 1\nUsers A-H)]
    DATA --> S2[(Shard 2\nUsers I-P)]
    DATA --> S3[(Shard 3\nUsers Q-Z)]
    Q[Query: User 'Maria'] --> ROUTER{Shard\nRouter}
    ROUTER -->|Q-Z shard| S3

    style DATA fill:#2C3E50,color:#fff
    style S1 fill:#27AE60,color:#fff
    style S2 fill:#E67E22,color:#fff
    style S3 fill:#8E44AD,color:#fff
    style ROUTER fill:#E74C3C,color:#fff
```

**Sharding:** Each node holds a *subset* of the data, determined by a shard key. Queries are routed to the right shard.

**Use when:** Data volume exceeds one machine, massive write throughput needed

---

### Real-World Distributed Architecture: A Modern Data Platform

```mermaid
graph TB
    APP[📱 Application Tier] --> LB[Load Balancer]
    LB --> PG1[(PostgreSQL\nPrimary)]
    LB --> CACHE[Redis Cache]
    PG1 --> PG2[(PostgreSQL\nRead Replica EU)]
    PG1 --> PG3[(PostgreSQL\nRead Replica US)]
    APP --> MONGO[(MongoDB Atlas\nDocument Store)]
    APP --> DW[☁️ BigQuery\nData Warehouse]
    MONGO --> PIPELINE[ETL Pipeline\nAirflow]
    PG1 --> PIPELINE
    PIPELINE --> DW

    style APP fill:#2C3E50,color:#fff
    style LB fill:#E74C3C,color:#fff
    style CACHE fill:#E67E22,color:#fff
    style DW fill:#3498DB,color:#fff
    style PIPELINE fill:#27AE60,color:#fff
```

> 🗺️ **Notice:** A production system rarely uses just one database. Different parts of the system use the *right* database for their specific need. This is called **polyglot persistence**.

---

## 6. How Modern Architectures Support Scalability, Performance & Reliability

### Three Goals, Always in Tension

Every system you build will be evaluated against three properties:

```mermaid
graph TB
    GOAL[Modern Database Goals] --> SC[📈 Scalability\nHandle more data\nand more users\nwithout breaking]
    GOAL --> PE[⚡ Performance\nQueries execute\nfast — milliseconds,\nnot minutes]
    GOAL --> RE[🛡️ Reliability\nSystem stays up\nand data stays\naccurate]

    SC --> SC1[Vertical Scaling\nBigger machine]
    SC --> SC2[Horizontal Scaling\nMore machines]
    PE --> PE1[Indexing]
    PE --> PE2[Caching]
    PE --> PE3[Query optimisation]
    RE --> RE1[Replication]
    RE --> RE2[Backups]
    RE --> RE3[Failover]

    style SC fill:#3498DB,color:#fff
    style PE fill:#E67E22,color:#fff
    style RE fill:#27AE60,color:#fff
```

---

### Scalability: Vertical vs Horizontal

| | Vertical Scaling (Scale Up) | Horizontal Scaling (Scale Out) |
|---|---|---|
| **What it means** | Upgrade to a bigger server | Add more servers |
| **Cost** | Expensive, non-linear | Cheaper, linear |
| **Complexity** | Simple — same architecture | Complex — need distributed logic |
| **Limit** | Physical machine limits | Nearly unlimited |
| **Downtime** | Often required | Usually none |
| **Used by** | Small–medium relational DBs | Cloud-native, NoSQL, warehouses |

---

### Performance: Why Indexes Change Everything

Without an index, finding one row in a million-row table means reading every row — a **full table scan**.

```mermaid
graph LR
    Q[Query: WHERE email = 'ana@example.com'] --> NOIDX{No Index}
    NOIDX --> SCAN[Read all 1,000,000 rows\n😰 Slow]
    Q --> IDX{With Index\nb-tree on email}
    IDX --> FAST[Jump directly to row\n⚡ Fast]

    style SCAN fill:#E74C3C,color:#fff
    style FAST fill:#27AE60,color:#fff
```

> 💡 An index is a separate data structure (usually a B-tree) that maps column values to row locations. It's like the index at the back of a book — you find the word, then jump to the right page.

---

### Reliability: The Three Pillars

| Pillar | Mechanism | What It Protects Against |
|--------|-----------|-------------------------|
| **Redundancy** | Replication, RAID | Single point of failure |
| **Recovery** | Backups, point-in-time restore | Data corruption, accidental deletion |
| **Failover** | Automatic promotion of replica | Primary server crash |

#### Measuring Reliability: The 9s

| Uptime SLA | Downtime Per Year | Downtime Per Month |
|------------|------------------|--------------------|
| 99% | 87.6 hours | 7.3 hours |
| 99.9% | 8.7 hours | 43.8 minutes |
| 99.99% | 52 minutes | 4.3 minutes |
| 99.999% | 5.3 minutes | 26 seconds |

Enterprise systems typically target **99.99%** ("four nines") or better. Achieving this requires replication, automated failover, and geographically distributed nodes.

---

### ✅ Decision Framework: Choosing the Right Database

Use this checklist when approaching a new system design problem:

```mermaid
flowchart TD
    START[New system requirement] --> Q1{Is schema\nfixed or flexible?}
    Q1 -->|Fixed| Q2{Need ACID\ntransactions?}
    Q1 -->|Flexible| Q3{What's the\ndata model?}
    Q2 -->|Yes| REL[🔷 Relational\nPostgreSQL / MySQL]
    Q2 -->|No, but SQL| WH[☁️ Data Warehouse\nBigQuery / Snowflake]
    Q3 -->|JSON documents| DOC[📄 MongoDB]
    Q3 -->|Key lookups / cache| KV[🗝️ Redis]
    Q3 -->|Time-series / events| COL[📊 Cassandra]
    Q3 -->|Connected entities| GR[🔗 Neo4j]

    style REL fill:#3498DB,color:#fff
    style WH fill:#8E44AD,color:#fff
    style DOC fill:#E67E22,color:#fff
    style KV fill:#E74C3C,color:#fff
    style COL fill:#27AE60,color:#fff
    style GR fill:#2ECC71,color:#fff
```

---

### 🧪 Lab Preview: Exploring Modern Database Architectures

In the companion lab for this module, you will:

1. **Connect** to a running PostgreSQL instance
2. **Examine** its schema — tables, columns, primary keys, foreign keys
3. **Run** basic queries to explore the data and its relationships
4. **Compare** the relational structure with a sample MongoDB document from the same domain
5. **Document** your observations: what's similar? what's fundamentally different?

The lab is in [`/lab/README.md`](./lab/README.md).

---

## Wrap-Up Reflection

Take 5 minutes and think through these questions before moving to the lab:

- You're building a system to track real-time GPS location data from 10,000 delivery drivers, updating every 3 seconds. Which type of database would you reach for first — relational, document, key-value, or columnar? What drove your choice?

- A startup tells you they're storing all their data in a single PostgreSQL table "for simplicity." They're now experiencing slow queries as the table has grown to 50 million rows. What concepts from this module might explain their performance problem, and what are two strategies they could explore?

- In your own words, explain the CAP Theorem to someone who has never heard of it. Use an analogy from everyday life (not a database).

---

## Resources

**Core Reading**
- [PostgreSQL Documentation — Architecture Overview](https://www.postgresql.org/docs/current/overview.html)
- [MongoDB — What is NoSQL?](https://www.mongodb.com/nosql-explained)
- [AWS — Types of Databases](https://aws.amazon.com/products/databases/)

**Deep Dives**
- [Designing Data-Intensive Applications — Martin Kleppmann (O'Reilly)](https://dataintensive.net/) — *the* definitive book on modern database systems
- [CAP Theorem Explained — Brewer's Original Talk](https://www.infoq.com/articles/cap-twelve-years-later-how-the-rules-have-changed/)
- [The Original Relational Model Paper — E.F. Codd, 1970](https://www.seas.upenn.edu/~zives/03f/cis550/codd.pdf)

**Interactive Practice**
- [SQLZoo — Interactive SQL tutorials](https://sqlzoo.net/)
- [MongoDB University — Free courses](https://university.mongodb.com/)
- [Use the Index, Luke — SQL indexing deep dive](https://use-the-index-luke.com/)

**Next in This Course**
- 📘 Module 2: Database Design and Normalisation
- 📘 Module 3: Querying and Managing Relational Data with SQL
