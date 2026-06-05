# 🛢️ Relational Database Management System for Airport Operations

A comprehensive, production-ready Relational Database Management System (RDBMS) architecture mapped in **SQL** to orchestrate real-time airport logistics, ticket reservations, passenger tracking, and personnel schedules[cite: 16]. Developed for the **Database Systems (CC-230)** curriculum under **Sir Muhammad Adeel**[cite: 19].

## 📊 Database Architecture & Entity-Relationship Schema
The relational data layer map below outlines the constraints and table structures that drive the administrative ecosystem:

![Airport ERD Map](AirportSystem%20ERD.jpg)

---

## 🧬 System Normalization Metrics

The core database structures have been systematically evaluated across formal normalization boundaries to eliminate cross-relational anomalies and handle operational consistency[cite: 19]:

### 1️⃣ First Normal Form (1NF)
* **Atomic Structural Transition:** Cleaned repeating non-atomic composite lists (such as multi-seat allocations or composite traveler names) into standalone atomic fields[cite: 19].
* **Integrity Base:** Established uniform row processing thresholds across all generated relational records[cite: 19].

### 2️⃣ Second Normal Form (2NF)
* **Partial Dependency Resolution:** Separated functional fields that relied partially on compound identifiers rather than full entity keys[cite: 19].
* **Modular Schema Splitting:** Broken data segments into dedicated operational tables (such as isolating distinct travelers, scheduling, and billing registries) to enforce complete key dependency[cite: 19].

### 3️⃣ Third Normal Form (3NF)
* **Transitive Dependency Elimination:** Decoupled structural data paths where non-prime fields depended functionally on other non-prime structural elements[cite: 19].
* **Foreign Key Distribution:** Distributed transaction keys uniformly to remove functional routing dependencies across related core models[cite: 19].

---

## 📁 Repository Blueprint
* `schema.sql` - Main Data Definition Language (DDL) configurations setting up relational constraints alongside structural tables and initial sample data seeding[cite: 16].
* `queries.sql` - Transactional query layers, exception rules, data modifications, and analytical structural views[cite: 16].
* `AirportSystem ERD.jpg` - High-fidelity Entity-Relationship Diagram mapping logical data connections across the system[cite: 16].