![Module 1 - Intro to Modern Databases](https://img.shields.io/badge/Module_1-Intro_to_Modern_Databases-58A6FF?style=for-the-badge)
![Duration](https://img.shields.io/badge/Duration-120_min-3FB950?style=for-the-badge)
![Tools](https://img.shields.io/badge/Tools-PostgreSQL-F78166?style=for-the-badge&logo=postgresql&logoColor=white)
![Level](https://img.shields.io/badge/Level-Beginner-BC8CFF?style=for-the-badge)
![AI Integration](https://img.shields.io/badge/AI_Integration-Enabled-E3B341?style=for-the-badge&logo=anthropic&logoColor=white)

# Module 1: Introduction to Modern Database Systems

**Session Time:** 120 minutes

---

## Prerequisites

- Basic familiarity with spreadsheets or tabular data (Excel, Google Sheets)
- No prior database experience required
- A working PostgreSQL installation (see Setup in the lab)

---

## Table of Contents

1. [Learning Objectives](#learning-objectives)
2. [What You Will Learn](#what-you-will-learn)
3. [Section 1: Core Concepts and Components of Modern Database Systems](#section-1-core-concepts-and-components-of-modern-database-systems)
4. [Section 2: Relational, Non-Relational, and Distributed Databases](#section-2-relational-non-relational-and-distributed-databases)
5. [Section 3: Modern Architectures for Scalability, Performance, and Reliability](#section-3-modern-architectures-for-scalability-performance-and-reliability)
6. [Section 4: How AI Systems Use Databases](#section-4-how-ai-systems-use-databases)
7. [Wrap-Up Reflection](#wrap-up-reflection)
8. [Resources](#resources)

---

## Learning Objectives

By the end of this module, you'll be able to:

- Explain the core concepts and components of modern database systems.
- Compare relational, non-relational, and distributed databases in terms of structure and use cases.
- Evaluate how modern architectures support scalability, performance, and reliability.

---

## What You Will Learn

Imagine a hospital that needs to track thousands of patients, their medical history, prescriptions, lab results, and appointments — all updated simultaneously by dozens of doctors and nurses. A set of Excel files quickly becomes a liability: data gets duplicated, updates conflict, and finding a patient's full history requires opening ten different spreadsheets. A database is built precisely to solve this problem at scale.

In this module, you will explore the landscape of modern database systems — from the classic relational databases that power most of the world's business applications, to the document stores, key-value caches, and vector databases that underpin modern AI systems. You will learn what makes each type of database different, when to use each, and how they are combined in real production architectures.

By the end of this session, you will be able to look at any data problem — an e-commerce platform, a recommendation engine, a medical records system — and make an informed first recommendation about which type of database belongs at its core.

> 💡 **Big idea:** The right database isn't the most powerful one — it's the one whose data model matches your problem.

---

## Section 1: Core Concepts and Components of Modern Database Systems

### What Is a Database?

A **database** is an organized collection of structured information stored electronically and managed by a **Database Management System (DBMS)**. The DBMS is the software layer that sits between your application and the raw data on disk — handling queries, enforcing rules, managing concurrent access, and ensuring data integrity.

| Feature | Spreadsheet | DBMS |
|---------|-------------|------|
| Structure | Flat rows and columns | Tables, documents, graphs, or key-value pairs |
| Scale | Thousands of rows (practical limit) | Billions of rows (with proper design) |
| Concurrent access | Single user or manual merge | Thousands of simultaneous connections |
| Data integrity | Manual (easy to break) | Enforced via constraints and transactions |
| Query capability | Formula-based | Full query language (SQL or equivalent) |
| Relationships | Copy-paste across sheets | Foreign keys and joins |

### Schemas

A **schema** defines the structure of your data: what tables exist, what columns each table has, what data types those columns accept, and what constraints apply. Think of it as the blueprint your data must conform to before it is stored.

### ACID Properties

The four ACID properties are the foundation of reliable database transactions:

| Property | Meaning | Example |
|----------|---------|---------|
| **Atomicity** | A transaction is all-or-nothing | A bank transfer either completes both debit and credit, or neither |
| **Consistency** | Data always moves from one valid state to another | A foreign key constraint prevents orphaned order records |
| **Isolation** | Concurrent transactions don't interfere | Two cashiers selling the last item don't both succeed |
| **Durability** | Committed data survives system failures | A confirmed order persists even if the server crashes immediately after |

> 🧠 **Key concept:** ACID properties are the foundation of database reliability. Every time you see a "transaction" in a database context, these four guarantees are what you are counting on. Non-relational databases often relax one or more of these properties in exchange for speed or scalability — understanding the trade-off is critical.

### How It All Fits Together

```mermaid
flowchart TD
    A[Client Application] --> B[Connection Pool]
    B --> C[DBMS — Query Parser]
    C --> D{Query Optimizer}
    D --> E[Execution Engine]
    E --> F[(Storage Engine)]
    F --> G[Disk / SSD]
    D --> H[Query Cache]
    H --> A

    style A fill:#161B22,color:#E6EDF3,stroke:#58A6FF
    style B fill:#161B22,color:#E6EDF3,stroke:#58A6FF
    style C fill:#161B22,color:#E6EDF3,stroke:#58A6FF
    style D fill:#161B22,color:#E6EDF3,stroke:#E3B341
    style E fill:#161B22,color:#E6EDF3,stroke:#58A6FF
    style F fill:#1C2A3A,color:#58A6FF,stroke:#58A6FF
    style G fill:#161B22,color:#8B949E,stroke:#30363D
    style H fill:#161B22,color:#3FB950,stroke:#3FB950
```

### Follow-Along: Connect to PostgreSQL

Open your terminal and connect to PostgreSQL:

```bash
# Connect using psql (replace 'your_username' with your PostgreSQL username)
psql -U your_username -d postgres
```

Once connected, run these orientation commands:

```sql
-- Check your PostgreSQL version
SELECT version();

-- List all databases
\l

-- Connect to the lab database (after running schema_and_seed.sql)
\c lab_module1

-- List all tables in the current database
\dt

-- Describe the structure of a specific table
\d customers

-- Exit psql
\q
```

---

## Section 2: Relational, Non-Relational, and Distributed Databases

### Relational Databases

Relational databases store data in **tables** (rows and columns), enforce strict **schemas**, use **SQL** as the query language, and connect tables via **foreign keys**. They are optimized for complex queries with joins, aggregate functions, and transactions. PostgreSQL, MySQL, and SQL Server are the dominant relational systems.

### Non-Relational Databases

Non-relational (NoSQL) databases abandon the table structure in favor of data models that fit specific access patterns:

- **Document stores** (MongoDB, Firestore): store JSON-like documents. Ideal when your data naturally groups together (an order with all its items embedded) and when schema flexibility matters.
- **Key-value stores** (Redis, DynamoDB): store a value indexed by a key. Extremely fast lookups. Used for caching, sessions, and leaderboards where you always know the exact key you need.
- **Columnar stores** (Cassandra, BigQuery): organize data by column rather than by row. Optimized for analytical queries that read a few columns across billions of rows.
- **Graph databases** (Neo4j, Amazon Neptune): model data as nodes and edges. Excel at traversing relationships — fraud detection, recommendation engines, social networks.
- **Vector databases** (pgvector, Pinecone): store high-dimensional embeddings and retrieve by similarity rather than exact match. The backbone of modern AI search and RAG systems.

### Distributed Databases

A distributed database spreads data across multiple machines (nodes). This unlocks horizontal scaling — add more servers to handle more load — but introduces new challenges: what happens when a network partition separates nodes? The **CAP theorem** states that a distributed system can guarantee at most two of three properties: **Consistency**, **Availability**, and **Partition Tolerance**.

### Database Families Map

![Database Families Map](assets/database_families_map.png)

### Choosing the Right Database

```mermaid
flowchart TD
    A[New Data Problem] --> B{Is the data structured\nwith fixed relationships?}
    B -->|Yes| C{Do you need\nACID transactions?}
    B -->|No| D{What is the\nprimary access pattern?}
    C -->|Yes| E[Relational DB\nPostgreSQL / MySQL]
    C -->|No, analytics| F[Columnar / Warehouse\nBigQuery / Redshift]
    D -->|Retrieve by exact key| G[Key-Value Store\nRedis / DynamoDB]
    D -->|Flexible JSON docs| H[Document Store\nMongoDB / Firestore]
    D -->|Similarity search| I[Vector DB\npgvector / Pinecone]
    D -->|Graph traversal| J[Graph DB\nNeo4j / Neptune]

    style A fill:#161B22,color:#E6EDF3,stroke:#E3B341
    style B fill:#161B22,color:#E6EDF3,stroke:#E3B341
    style C fill:#161B22,color:#E6EDF3,stroke:#E3B341
    style D fill:#161B22,color:#E6EDF3,stroke:#E3B341
    style E fill:#1C2A3A,color:#58A6FF,stroke:#58A6FF
    style F fill:#1C2A3A,color:#E3B341,stroke:#E3B341
    style G fill:#1C2A3A,color:#3FB950,stroke:#3FB950
    style H fill:#2A1C1C,color:#F78166,stroke:#F78166
    style I fill:#2A1C1C,color:#E3B341,stroke:#E3B341
    style J fill:#2A1C1C,color:#BC8CFF,stroke:#BC8CFF
```

### Comparison Table

| Feature | Relational | Document | Key-Value | Columnar |
|---------|-----------|----------|-----------|----------|
| **Data model** | Tables with rows and columns | JSON documents | Key → value pairs | Columns grouped by partition key |
| **Schema** | Strict, defined upfront | Flexible, per-document | None | Partially defined |
| **Query language** | SQL | Query API / MQL | GET / SET commands | SQL dialect or API |
| **Best for** | Transactions, reporting, joins | Catalogs, user profiles, CMSs | Caching, sessions, counters | Analytics on wide datasets |
| **Example** | PostgreSQL, MySQL | MongoDB, Firestore | Redis, DynamoDB | Cassandra, BigQuery |

> ⚠️ **Watch out:** Don't pick NoSQL just because it sounds modern — the majority of business problems (reporting, transactional systems, financial records, HR data) are still best solved with a well-designed relational database. NoSQL shines when the relational model genuinely doesn't fit your access pattern.

### Follow-Along: Explore the E-Commerce Schema

After running `schema_and_seed.sql` in the lab (see the Lab README), run these queries:

```sql
-- How many tables are in the schema?
SELECT table_name FROM information_schema.tables
WHERE table_schema = 'public';

-- What does the customers table look like?
SELECT * FROM customers LIMIT 5;

-- Join orders to customers
SELECT c.first_name, c.last_name, o.order_date, o.total_amount
FROM customers c
JOIN orders o ON c.id = o.customer_id
LIMIT 10;
```

---

## Section 3: Modern Architectures for Scalability, Performance, and Reliability

### Vertical vs. Horizontal Scaling

**Vertical scaling** means upgrading the hardware of a single machine — more RAM, faster CPU, larger SSD. It is simple but has a hard ceiling: there is only so large a single server can get, and downtime is required to upgrade.

**Horizontal scaling** means adding more machines to distribute the workload. It is more complex to implement but removes the ceiling and eliminates single points of failure.

| Strategy | How | Pros | Cons |
|---------|-----|------|------|
| Vertical scaling | Bigger server | Simple, no application changes | Hard ceiling, expensive at the top |
| Horizontal scaling | More servers | Virtually unlimited capacity | Complex data distribution, consistency challenges |
| Read replicas | Copy of DB for read traffic | Reduces load on primary | Slight replication lag |
| Sharding | Split data across nodes by key | Scales writes | Complex routing, cross-shard queries are expensive |
| Caching | Redis/Memcached in front of DB | Near-zero latency for hot data | Cache invalidation is notoriously hard |

### Managed Cloud Services

Modern data teams rarely manage bare-metal databases. Cloud providers abstract away the hardware, OS patching, backups, and failover:

- **Amazon RDS / Aurora** — managed PostgreSQL and MySQL
- **MongoDB Atlas** — managed MongoDB with global clusters
- **Google BigQuery** — serverless columnar warehouse; no cluster to manage
- **Redis Cloud** — managed Redis with persistence and replication

> 💡 **Insight:** The shift to managed services has fundamentally changed database work. Database administrators once spent most of their time on hardware provisioning and patching. Today, the value is in schema design, query optimization, and choosing the right data model for the problem. Infrastructure is increasingly someone else's problem.

---

## Section 4: How AI Systems Use Databases

Modern AI applications are not just consumers of data — they are among the most intensive database users that exist. Every component of an AI system touches a database in a different way.

### The AI Data Stack

```mermaid
flowchart LR
    A[Raw Data Sources] --> B[(PostgreSQL\nFeature Store)]
    B --> C[ML Model\nTraining]
    C --> D[Trained Model]
    D --> E[Inference API]
    E --> F[(PostgreSQL\nPrediction Logs)]
    F --> G[Analytics\nDashboard]
    B --> H[(Redis\nReal-time\nFeature Cache)]
    H --> E
    B --> I[(pgvector\nEmbedding Store)]
    I --> E

    style A fill:#161B22,color:#E6EDF3,stroke:#30363D
    style B fill:#1C2A3A,color:#58A6FF,stroke:#58A6FF
    style C fill:#161B22,color:#E6EDF3,stroke:#BC8CFF
    style D fill:#161B22,color:#BC8CFF,stroke:#BC8CFF
    style E fill:#161B22,color:#E6EDF3,stroke:#E3B341
    style F fill:#1C2A3A,color:#58A6FF,stroke:#58A6FF
    style G fill:#161B22,color:#3FB950,stroke:#3FB950
    style H fill:#1C2A3A,color:#3FB950,stroke:#3FB950
    style I fill:#2A1C1C,color:#E3B341,stroke:#E3B341
```

### Database Roles in AI Systems

| AI System Component | Database Role | Example Database |
|--------------------|--------------|-----------------|
| Training data storage | Durable, queryable store for labeled datasets | PostgreSQL, S3 + Athena |
| Feature serving (real-time) | Low-latency retrieval of precomputed features | Redis |
| Feature serving (batch) | Versioned, queryable feature tables | PostgreSQL, BigQuery |
| Prediction logging | Append-only log of model outputs | PostgreSQL, BigQuery |
| Embedding search | Similarity-based retrieval for RAG | pgvector, Pinecone, Weaviate |
| Model registry | Metadata about model versions and artifacts | PostgreSQL (via MLflow) |

### Vector Databases and Semantic Search

A **vector database** stores high-dimensional numerical arrays called **embeddings** — mathematical representations of text, images, or audio generated by a neural network. Similar content has embeddings that are numerically close in the high-dimensional space.

When you type a question into an AI assistant, the system:
1. Converts your question into an embedding (a vector of ~1,536 numbers)
2. Queries the vector database for the most similar stored embeddings using **Approximate Nearest Neighbor (ANN)** search
3. Retrieves the matching documents and feeds them as context to the language model
4. Returns an answer grounded in that retrieved context

This architecture is called **Retrieval-Augmented Generation (RAG)**, and it is how AI assistants avoid hallucinating facts — they look them up in a database first.

> 🧠 **Key concept:** Every AI assistant you interact with — including this one — reads from and writes to databases on every request. The "intelligence" is in the model; the "memory" is in the database. Without the database layer, a language model has no persistent knowledge of your history, your documents, or the latest information in the world.

---

## Wrap-Up Reflection

Take 5 minutes to think through these questions before the lab. You don't need to write long answers — bullet points are fine.

**1. Architecture recommendation:**
A healthcare company needs to store patient records that include structured demographics (name, date of birth, insurance ID), unstructured doctor notes (free text, variable length), and medical images (X-rays, MRIs). Which database type or combination of types would you recommend, and why? What trade-offs does your recommendation involve?

**2. Explain to a colleague:**
Explain the difference between vertical and horizontal scaling to a non-technical colleague using an everyday analogy. (Hint: think about restaurants, highways, or checkout lanes.)

**3. Looking ahead:**
In Module 2, you'll design and normalize a relational schema from scratch. Based on what you learned today about relational databases and ACID properties, what problems do you think normalization is designed to solve?

---

## Resources

### Core Reading
- [PostgreSQL Documentation — About PostgreSQL](https://www.postgresql.org/about/) — overview of PostgreSQL's architecture and capabilities
- [MongoDB — What Is NoSQL?](https://www.mongodb.com/resources/basics/databases/nosql-explained) — comprehensive introduction to non-relational database types
- [Redis Documentation — Data Types](https://redis.io/docs/manual/data-types/) — overview of Redis data structures and their use cases

### Deep Dives
- [Designing Data-Intensive Applications](https://dataintensive.net/) — Martin Kleppmann's definitive book on distributed systems and database internals
- [CAP Theorem — Brewer's Conjecture and the Feasibility of Consistent, Available, Partition-Tolerant Web Services](https://www.cs.berkeley.edu/~brewer/cs262b-2004/PODC-keynote.pdf) — the original paper by Eric Brewer

### Interactive Practice
- [pgexercises.com](https://pgexercises.com/) — free, browser-based PostgreSQL exercises from basic SELECT to advanced window functions
- [MongoDB University — M001: MongoDB Basics](https://learn.mongodb.com/learning-paths/introduction-to-mongodb) — free official course from MongoDB on document database fundamentals

### Next in This Course
- 📘 Module 2: Database Design and Normalization
- 📘 Module 3: Querying and Managing Relational Data with SQL
