# **Module 1: Introduction to Modern Database Systems — Instructor Guide**

**Module Time:** 120 minutes

---

**What This Module is About:**  
This module builds students' foundational mental map of the modern database landscape — covering how relational, non-relational, and distributed systems differ in structure, purpose, and trade-offs. Students leave able to look at a system requirement and reason confidently about which category of database belongs there.

**Core Objectives:**
- Explain the core concepts and components of modern database systems
- Compare relational, non-relational, and distributed databases in terms of structure and use cases
- Evaluate how modern architectures support scalability, performance, and reliability

**Must-Hit Topics:**
- Why databases have diversified beyond relational — the historical context that drove it
- The anatomy shared by all database systems (query engine, storage engine, cache, indexes)
- The three families: relational, NoSQL, distributed — and the key differences between them
- ACID properties and why they matter for real-world transactions
- The four NoSQL data models (document, key-value, columnar, graph) and their ideal use cases
- CAP Theorem: why you can only pick two of three properties in a distributed system
- Replication vs. sharding as distribution strategies
- How scalability, performance, and reliability are achieved in modern architectures

---

## 1. **What Is a Modern Database System?**
**(Time: ~20 minutes)**

- **Purpose:** Set the context for why the database landscape is so diverse today, and establish the shared anatomy that every database type has in common.

- **Talking Points:**
    - Open with a provocation: *"When you hear the word 'database', what do you picture?"* — most people picture a spreadsheet or SQL. That mental model is incomplete in 2025.
    - Walk through the timeline briefly: flat files → relational → the web explosion → NoSQL → cloud-native. The key inflection point is the 2000s when Google and Amazon hit walls with traditional RDBMS at internet scale.
    - Use the Instagram polyglot persistence example: one product, five different databases, each chosen for a specific job. This is the norm in production systems, not the exception.
    - Introduce the five core components shared by all database systems: Query Engine, Storage Engine, Cache Layer, Transaction Manager, Index Manager. Stress that when students write a SQL query, they're talking to the Query Engine — which then decides the most efficient way to retrieve the data.

- **Teaching Tips:**
    - Keep the history fast — it's context, not the lesson. 2–3 minutes maximum on the timeline.
    - The component diagram is a reference, not a deep dive. Tell students they will revisit each component in detail in later modules (indexes in M3, transactions in M3, containers in M9).
    - If you have a strong class, ask: *"Which component do you think has the biggest impact on query performance?"* — this primes them for the indexing discussion later.

---

## 2. **The Three Database Families**
**(Time: ~15 minutes)**

- **Purpose:** Give students the high-level taxonomy they need to orient themselves in the rest of the course — relational, NoSQL, and distributed are the three lenses through which every module will be viewed.

- **Talking Points:**
    - The three families are not competing — they are complementary. A mature data system often uses all three.
    - Relational: fixed schema, SQL, ACID guarantees. Best for structured data with complex relationships and transactional requirements.
    - Non-Relational (NoSQL): flexible schema, proprietary query languages, partial/configurable ACID. Best for unstructured or semi-structured data, speed, and scale.
    - Distributed: data spread across multiple nodes, sharded or replicated, often eventually consistent. Best for global scale and fault tolerance.
    - Walk through the comparison table row by row — pay special attention to the Schema and ACID rows, as these are where most confusion lives.

- **Teaching Tips:**
    - Students often confuse "distributed" as a third type on par with relational/NoSQL. Clarify: distribution is a *deployment strategy* — a relational or NoSQL database can both be distributed. The distinction is architectural.
    - A good checkpoint question: *"Name a use case where you'd definitely pick relational. Now name one where you'd definitely not."* — this surfaces existing intuitions before you correct them.

---

## 3. **Relational Databases — Structure and Strengths**
**(Time: ~20 minutes)**

- **Purpose:** Ensure students deeply understand the relational model — tables, keys, relationships — and why ACID properties make relational databases the backbone of transactional systems.

- **Talking Points:**
    - Walk through the ER diagram (Users → Orders → Order Items). Ask students to read the cardinality before you explain it — one user *places* many orders, one order *contains* many items.
    - ACID: use the bank transfer example. Walk through what happens **without** atomicity — money disappears. This is not theoretical; this caused real financial disasters before ACID was standard.
        - **A**tomicity: all or nothing. The whole transaction commits or the whole thing rolls back.
        - **C**onsistency: every transaction moves the database from one valid state to another. No half-written data.
        - **I**solation: two concurrent transactions don't see each other's intermediate state.
        - **D**urability: once committed, data survives a crash. It's on disk.
    - Show the SQL follow-along. Walk students through running the three queries against their PostgreSQL instance. The goal is to read the schema, not write queries — that comes in Module 3.
    - Close with the "when to use / when to avoid" guidance. Stress that avoiding relational doesn't mean it's inferior — it means a different tool is a better fit.

- **Teaching Tips:**
    - The bank transfer is the best pedagogical anchor for ACID. If students don't get ACID, come back to this example.
    - For the SQL follow-along, have students run the queries themselves — don't just show output on screen. If anyone can't connect, pair them with a student who can.
    - Common misconception to address: *"NoSQL is faster than SQL."* This is not categorically true — PostgreSQL with good indexes is extremely fast. The difference is in what each optimises for.

---

## 4. **Non-Relational Databases — Flexibility at Scale**
**(Time: ~25 minutes)**

- **Purpose:** Cover the four NoSQL data models, their structures, and their ideal use cases — so students can match a data shape to the right storage solution.

- **Talking Points:**
    - Start with the *why*: the web in the 2000s required storing billions of user-generated content objects with no consistent schema, at write speeds relational systems couldn't sustain. NoSQL was the answer.
    - **Document stores (MongoDB):** JSON-like documents, flexible schema, nested data. The example user document shows preferences as a nested object and tags as an array — impossible to represent cleanly in a single relational table without joins.
    - **Key-value stores (Redis):** Fastest possible lookup. A key maps directly to a value. Show the Redis SET/GET example. This is what powers session management and caching in nearly every web application.
    - **Columnar / wide-column stores (Cassandra):** Designed for massive write throughput and time-ordered data. Each row key maps to timestamped columns — ideal for IoT telemetry, event logs, activity feeds.
    - **Graph databases (Neo4j):** Nodes and edges as first-class citizens. Traversing relationships (e.g., "friends of friends who liked this post") is orders of magnitude faster than doing it with SQL JOINs.
    - Walk through the decision flowchart. Run through two or three scenarios with the class before students use it independently.

- **Teaching Tips:**
    - Don't spend equal time on all four models — document and key-value are by far the most commonly encountered. Give those the most time.
    - For graph databases, the social network example resonates with students. Fraud detection (finding unexpected connection patterns) is another strong hook for professional audiences.
    - Check for understanding before moving on: *"I have 50 million product reviews, each with different fields — some have photos, some have video, some have just text. Which NoSQL model fits best and why?"* (Answer: document store.)

---

## 5. **Distributed Databases — Thinking Beyond One Machine**
**(Time: ~25 minutes)**

- **Purpose:** Explain why single-node databases hit limits, how CAP Theorem frames the trade-offs in distributed systems, and how replication and sharding solve different problems.

- **Talking Points:**
    - Open with the single-server limits: CPU, RAM, disk, network, geography. Every one of these has a hard ceiling. When you hit it, the only options are: bigger machine (vertical scaling) or more machines (horizontal scaling).
    - **CAP Theorem:** In any distributed system, you can only guarantee two of: Consistency, Availability, Partition Tolerance. Since network partitions always happen eventually in real distributed systems, the real choice is CP vs AP.
        - CP systems (HBase, Zookeeper): prioritise consistency. If a partition happens, some nodes become unavailable rather than serve stale data.
        - AP systems (Cassandra, CouchDB): prioritise availability. Every node responds, but some responses may be slightly stale ("eventually consistent").
    - **Replication:** Every node holds a full copy of the data. Reads are served locally (fast, geographically close to users). Writes go to the primary and propagate. Use case: read-heavy workloads, disaster recovery, global distribution.
    - **Sharding:** Data is partitioned across nodes by a shard key. Each node holds a subset. Use case: write-heavy workloads where total data volume exceeds one machine.
    - Walk through the real-world architecture diagram (PostgreSQL primary/replicas + Redis + MongoDB + BigQuery + Airflow). This is what students will be building towards by the end of the course.

- **Teaching Tips:**
    - CAP Theorem trips students up. Use this analogy: *"Think of a Google Doc shared between three people in different countries. If the internet between them cuts out, do you want everyone to be able to keep editing (AP) or do you want everyone to stop until the connection is restored so nobody conflicts (CP)? Neither is wrong — it depends on what matters more."*
    - The real-world architecture diagram is a motivational anchor. Tell students: *"By Week 8, you will have built a version of this."*
    - Don't let students get lost in CAP theory. The key takeaway is: trade-offs exist and you must choose consciously, not by accident.

---

## 6. **How Modern Architectures Support Scalability, Performance & Reliability**
**(Time: ~10 minutes)**

- **Purpose:** Synthesise the module by connecting the three goals of any data system — scalability, performance, reliability — to the concrete mechanisms students have just learned.

- **Talking Points:**
    - Scalability: vertical (bigger machine, simple but limited and expensive) vs. horizontal (more machines, complex but nearly unlimited). Cloud-native systems are almost always designed for horizontal scaling.
    - Performance: indexes are the single biggest lever for query performance. Without an index, every query is a full table scan. With a B-tree index, you jump directly to the row. The analogy: finding a word in a book with vs. without an index at the back.
    - Reliability: the three pillars are redundancy (replication, RAID), recovery (backups, point-in-time restore), and failover (automatic promotion of a replica when primary fails). Tie this to uptime SLAs — 99.99% is the enterprise target, which allows only ~52 minutes of downtime per year.
    - Close with the decision framework flowchart — run through it together as a class using a scenario: *"You're building a ride-hailing app. Where does driver location data go? Where do trip records go? Where do surge pricing rules go?"*

- **Teaching Tips:**
    - This section is consolidation, not new content. Keep it fast and interactive.
    - The SLA table is a great reality check — many students have never thought about what "five nines" actually means in hours of downtime.
    - The decision framework is something students should bookmark. It is directly applicable to the lab and to every project in the course.

---

## **Wrap-Up Reflection**
**(Time: ~5 minutes)**

- **Key Takeaways:**
    - There is no single best database — every choice is a deliberate trade-off between consistency, flexibility, speed, and scale. Knowing *why* to choose is the core skill.
    - All databases share the same fundamental anatomy (query engine, storage engine, cache, indexes), but each family optimises that anatomy for a different set of problems.
    - CAP Theorem is not an obstacle — it is a design tool. Understanding it lets you make conscious decisions about what your system guarantees.

- **Next Steps:** Students move directly to the companion lab — **Lab: Exploring Modern Database Architectures** — where they connect to a live PostgreSQL instance, examine its schema, run exploratory queries, and compare the relational structure to a MongoDB document from the same domain.

---
