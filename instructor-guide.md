# Instructor Guide — Module 1: Introduction to Modern Database Systems

---

## Session Overview

| Item | Detail |
|------|--------|
| Duration | 120 minutes |
| Format | Instruction + Lab |
| Tools | PostgreSQL (local or cloud-hosted) |
| Difficulty | Beginner |
| Week | 1, Class 1 |

---

## Timing Breakdown

| Time | Activity |
|------|----------|
| 0:00 – 0:05 | Welcome, introductions, and module framing |
| 0:05 – 0:25 | Section 1: Core concepts — database vs. spreadsheet, DBMS, ACID |
| 0:25 – 0:50 | Section 2: Database types — relational, document, key-value, columnar, vector |
| 0:50 – 1:05 | Section 3: Scalability architectures — vertical vs. horizontal, managed services |
| 1:05 – 1:15 | Section 4: AI system integration — where databases fit in the ML stack |
| 1:15 – 1:20 | Lab introduction and setup check |
| 1:20 – 1:55 | Lab: Exploring Modern Database Architectures |
| 1:55 – 2:00 | Debrief, reflection questions, preview of Module 2 |

---

## Key Concepts to Emphasize

1. **The data model is the decision.** A database's data model (tables, documents, key-value pairs, vectors) is its fundamental design choice. Every other characteristic — query language, scaling behavior, consistency guarantees — flows from that choice.

2. **ACID is not optional in financial systems.** Learners often think ACID is "extra" reliability. Emphasize that without ACID, a bank transfer could debit one account without crediting another. ACID is the minimum bar for anything involving money, healthcare, or legal records.

3. **NoSQL ≠ better than SQL.** Learners arrive having heard "NoSQL is modern and SQL is old." Push back on this. Most business applications are still best served by PostgreSQL. NoSQL wins when the *access pattern* doesn't fit the relational model — not by default.

4. **Managed services have changed the job.** Database administrators of 2010 spent 60% of their time on hardware, OS, and backups. Today, those are handled by RDS/Atlas/BigQuery. The skill that matters now is schema design and query optimization.

5. **Vector databases are the new frontier.** AI applications are creating an entirely new category of database usage. Learners who understand vector search will have a significant edge as AI integration becomes a standard data engineering skill.

---

## Common Misconceptions

**"NoSQL databases don't have schemas."**
Document databases like MongoDB are often called "schemaless," but this is misleading. The schema exists — it just lives in the application code rather than the database. This moves the enforcement responsibility to developers, which can be a source of subtle bugs. MongoDB Atlas even offers schema validation. The correct framing is *schema flexibility*, not *no schema*.

**"More hardware always fixes slow queries."**
Learners often assume that scaling up (more RAM, faster CPU) will solve any performance problem. Emphasize that a missing index on a 10-million-row table will be slow on any hardware. Query optimization and schema design almost always have more impact than hardware upgrades, and they cost nothing.

**"Cloud databases are always more expensive than on-premise."**
The TCO (total cost of ownership) calculation for databases is complex. On-premise databases look cheaper on a monthly infrastructure bill but hide the cost of DBA salaries, hardware procurement, disaster recovery setup, and patching. Cloud databases trade capital expense for operational expense, and for most teams the managed service is cheaper when fully accounted for.

---

## Discussion Prompts

**Prompt 1:** "You're advising a startup building a social network. They expect 10,000 users at launch but hope to reach 10 million within two years. Their data model includes users, posts, comments, likes, and follows. What database or combination of databases would you recommend, and what would you change as they scale?"
*(Expected: PostgreSQL for users/posts/comments, Redis for like counts and feeds, possibly a graph DB for the follower relationship. Scaling conversation should surface replication and caching.)*

**Prompt 2:** "Imagine you had to explain to a CFO why migrating from spreadsheets to a database costs $200,000 in year one but saves money long-term. What would you say?"
*(Expected: data integrity costs of errors, concurrent access, audit trails, regulatory compliance, analytics capability. This exercises business communication alongside technical concepts.)*

---

## Notes

### First-Day Setup
- Confirm all learners have PostgreSQL installed before class. Send a setup checklist 48 hours before the first session.
- Recommended: use a shared cloud PostgreSQL instance (Supabase free tier, Railway, or Render) if local installation is unreliable in the classroom environment.
- The `schema_and_seed.sql` file creates all tables and seed data. Run it together at the start of the lab so everyone has the same baseline.

### PostgreSQL Connection Troubleshooting

| Problem | Likely Cause | Fix |
|---------|-------------|-----|
| `psql: error: connection refused` | PostgreSQL service not running | `brew services start postgresql` (macOS) or `sudo service postgresql start` (Linux) |
| `role "username" does not exist` | Default role not created | `createuser -s $(whoami)` |
| `database "lab_module1" does not exist` | Schema file not run yet | Run `psql -U postgres -f schema_and_seed.sql` first |
| Permission denied | Wrong user | Connect as `postgres`: `psql -U postgres` |

### Pacing Notes
- Section 2 is the densest. If running behind, cut the columnar and graph examples short — learners will see those in later modules.
- The AI integration section (Section 4) tends to generate high engagement. Budget 5 minutes of overflow time here.
- If learners finish the lab early, direct them to the stretch goal in the lab README.

### Optional Live Demo
Connect to a live PostgreSQL instance and use `EXPLAIN ANALYZE` on a join query with and without an index to visually demonstrate the performance impact. This takes 10 minutes but dramatically reinforces why schema design matters.
