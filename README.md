# 🛫 Airport Management System DBMS

A relational database management system designed for airport operations using SQL.

This project demonstrates database design, entity relationships, normalization, constraints, sample data insertion, SQL views, joins, subqueries, and reporting queries for an airport management scenario.

---

## 📌 Project Overview

The **Airport Management System DBMS** is an academic database project that models the backend database layer of an airport operation system.

It manages data related to airports, airlines, aircraft, terminals, routes, flights, flight statuses, passengers, tickets, payments, and staff.

The project focuses on designing a clean relational schema with primary keys, foreign keys, and meaningful relationships between entities.

---

## 🎯 Purpose of the Project

The purpose of this project is to demonstrate practical database design using SQL. It covers database creation, table creation, primary/foreign key constraints, data insertion, entity relationships, normalization, joins, views, aggregation, subqueries, and update operations.

---

## 🧩 Main Entities

| Entity | Description |
|---|---|
| `Airports` | Stores airport name, city, and country |
| `Airlines` | Stores airline details and airline codes |
| `Aircrafts` | Stores aircraft model, manufacturer, capacity, and airline ownership |
| `Terminals` | Stores terminal and gate information |
| `FlightStatus` | Stores flight status descriptions |
| `Routes` | Connects departure and arrival airports |
| `Flights` | Stores flight schedule, aircraft, airline, route, and status |
| `Passengers` | Stores passenger personal and contact details |
| `Tickets` | Stores passenger booking and ticket details |
| `Payments` | Stores ticket payment information |
| `Staff` | Stores airport staff roles, salary, terminal assignment, and shift time |

---

## 🧬 Database Relationships

The database uses foreign keys to connect related tables.

Examples:

- Each aircraft belongs to an airline
- Each route connects a departure airport and an arrival airport
- Each flight is linked to an airline, aircraft, terminal, route, and flight status
- Each ticket belongs to a passenger and a flight
- Each payment is linked to a ticket
- Each staff member is assigned to a terminal

---

## 📊 Entity Relationship Diagram

The repository includes an ERD file:

```text
AirportSystem ERD.jpg
```

If the ERD image exists in the repository, it will be displayed below:

![Airport ERD](AirportSystem%20ERD.jpg)

---

## 🛠️ Tech Stack

| Category | Technology |
|---|---|
| Database | MySQL |
| Query Language | SQL |
| Tool | MySQL Workbench / phpMyAdmin / MySQL CLI |
| Concepts | ERD, Normalization, Joins, Views, Constraints |
| Project Type | Academic DBMS Project |

---

## 📁 Project Structure

```text
Airport-Management-System-DBMS/
│
├── schema.sql
├── queries.sql
├── AirportSystem ERD.jpg
└── README.md
```

---

## 📄 Important Files

| File | Description |
|---|---|
| `schema.sql` | Creates the database, tables, relationships, and sample data |
| `queries.sql` | Contains updates, views, joins, subqueries, and reporting queries |
| `AirportSystem ERD.jpg` | Visual Entity Relationship Diagram |
| `README.md` | Project documentation |

---

## 🧱 Database Schema Highlights

The project includes tables for:

```sql
Airports
Airlines
Aircrafts
Terminals
FlightStatus
Routes
Flights
Passengers
Tickets
Payments
Staff
```

The schema uses relational constraints to maintain data consistency between tables.

---

## 📊 SQL Views Included

| View | Purpose |
|---|---|
| `TicketDetails` | Shows ticket, passenger, airline, route, and payment information |
| `PassengerFlightInfo` | Shows passenger flight route and timing details |
| `FlightStatusOverview` | Shows flight status with airline and estimated arrival time |
| `PendingPayments` | Shows tickets with unpaid or pending payments |
| `StaffSchedule` | Shows staff roles, terminals, and shift timings |
| `RouteInfo` | Shows departure and arrival airports with route distance |

---

## 🚀 How to Run Locally

### 1. Install MySQL

Install one of the following:

- MySQL Workbench
- XAMPP with MySQL
- phpMyAdmin
- MySQL command line client

### 2. Clone the Repository

```bash
git clone https://github.com/fayzliaqat/Airport-Management-System-DBMS.git
cd Airport-Management-System-DBMS
```

### 3. Run `schema.sql`

Open `schema.sql` in MySQL Workbench or any SQL editor and execute it.

This will create the database, create all tables, add relationships, and insert sample records.

### 4. Run `queries.sql`

After successfully running `schema.sql`, execute `queries.sql`.

This will run update operations, create SQL views, and execute sample joins and analytical queries.

---

## 🧪 Example Queries

### View All Ticket Details

```sql
SELECT * FROM TicketDetails;
```

### View Passenger Flight Information

```sql
SELECT * FROM PassengerFlightInfo;
```

### View Pending Payments

```sql
SELECT * FROM PendingPayments;
```

### View Staff Schedule

```sql
SELECT * FROM StaffSchedule;
```

### Count Flights by Airline

```sql
SELECT A.AirlineName, COUNT(*) AS TotalFlights
FROM Flights F
JOIN Airlines A ON F.AirlineID = A.AirlineID
GROUP BY A.AirlineName;
```

---

## ✅ Concepts Demonstrated

- Relational database design
- Entity Relationship Diagram
- Primary keys
- Foreign keys
- One-to-many relationships
- Data seeding
- SQL joins
- SQL views
- SQL subqueries
- SQL aggregation
- SQL update operations
- Normalization up to 3NF
- Query-based reporting

---

## ✅ Current Status

This project is complete as an academic DBMS project. It focuses on backend database design and SQL query execution rather than a front-end dashboard.

---

## ⚠️ Limitations

- No front-end interface
- No stored procedures yet
- No triggers yet
- No user roles or authentication
- Sample data is limited
- Some fields can be improved with stricter constraints
- No application layer is connected to the database yet

---

## 🔮 Future Improvements

- Add stored procedures
- Add triggers for payment and ticket updates
- Add indexes for faster searching
- Add user roles such as admin, staff, and passenger
- Add a simple web or desktop interface
- Add booking cancellation logic
- Add more realistic flight schedule data
- Add database backup and restore instructions
- Improve constraints for phone numbers, email, and passport numbers

---

## 👨‍💻 Author

**Fayz Liaqat**  
Artificial Intelligence Student
