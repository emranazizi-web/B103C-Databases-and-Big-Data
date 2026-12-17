# Online Academy Management System

A MySQL database for an online academy. It stores students, instructors, courses, enrollments and payments.

## Folder Structure

```
Online_Academy_System/
├── database/
│   ├── 01_create_database.sql   creates the database
│   ├── 02_create_tables.sql     creates the 5 tables
│   ├── 03_insert_data.sql       adds the sample data
│   └── 04_queries.sql           20 example queries
├── diagrams/
│   └── online_academy_erd.png   ER diagram
└── README.md
```

## Tables

| Table | Columns |
|---|---|
| students | student_id (PK), first_name, last_name, email, phone, registration_date |
| instructors | instructor_id (PK), first_name, last_name, email, specialization |
| courses | course_id (PK), course_name, description, price, duration, instructor_id (FK) |
| enrollments | enrollment_id (PK), student_id (FK), course_id (FK), enrollment_date, status |
| payments | payment_id (PK), enrollment_id (FK), amount, payment_date, payment_status |

## Relationships

- One instructor teaches many courses.
- One student can have many enrollments.
- One course can have many enrollments.
- One enrollment has one payment.

A student cannot enroll in the same course twice, because of `UNIQUE (student_id, course_id)` in `enrollments`.

## ER Diagram

![ER Diagram](https://github.com/emranazizi-web/B103C-Databases-and-Big-Data/blob/main/diagrams/Screenshot%202026-12-13%20112030.png)

## How to Run

1. Start the MySQL service in **DBngin**.
2. In **DBeaver**, create a MySQL connection: host `localhost`, port `3306`, user `root`, empty password.
3. Open each SQL file, select the connection (**Ctrl + 9**) and run it with **Alt + X**, in this order:
   1. `01_create_database.sql`
   2. `02_create_tables.sql`
   3. `03_insert_data.sql`
   4. `04_queries.sql`
4. To run a single query, click inside it and press **Ctrl + Enter**.

Running files 01–03 again resets the database to the original data.

## Example Query

Total money received:

```sql
SELECT SUM(amount) AS total_received
FROM payments
WHERE payment_status = 'Paid';
```
