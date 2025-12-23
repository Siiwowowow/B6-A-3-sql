# Vehicle Rental SQL Assignment

## Project Overview
This project demonstrates SQL queries on a Vehicle Rental Management System database.  
It includes queries to:
- Retrieve bookings with customer and vehicle names.
- Find vehicles that have never been booked.
- Filter available vehicles by type.
- Count total bookings per vehicle.

---

## Database Tables

### Users
| user_id | name    | email               | phone       | role      |
|---------|---------|-------------------|------------|-----------|
| 1       | Alice   | alice@example.com  | 1234567890 | Customer  |
| 2       | Bob     | bob@example.com    | 0987654321 | Admin     |
| 3       | Charlie | charlie@example.com| 1122334455 | Customer  |

### Vehicles
| vehicle_id | name          | type  | model | registration_number | rental_price | status       |
|------------|---------------|-------|-------|--------------------|--------------|--------------|
| 1          | Toyota Corolla| car   | 2022  | ABC-123            | 50           | available    |
| 2          | Honda Civic   | car   | 2021  | DEF-456            | 60           | rented       |
| 3          | Yamaha R15    | bike  | 2023  | GHI-789            | 30           | available    |
| 4          | Ford F-150    | truck | 2020  | JKL-012            | 100          | maintenance |

### Bookings
| booking_id | user_id | vehicle_id | start_date | end_date | status    | total_cost |
|------------|--------|------------|------------|---------|-----------|------------|
| 1          | 1      | 2          | 2023-10-01 | 2023-10-05 | completed | 240        |
| 2          | 1      | 2          | 2023-11-01 | 2023-11-03 | completed | 120        |
| 3          | 3      | 2          | 2023-12-01 | 2023-12-02 | confirmed | 60         |
| 4          | 1      | 1          | 2023-12-10 | 2023-12-12 | pending   | 100        |

---

## SQL Queries Overview

### Query 1: JOIN
Retrieve booking info along with customer and vehicle names.  
Refer `queries.sql`.

### Query 2: NOT EXISTS
Find vehicles that have never been booked.  
Refer `queries.sql`.

### Query 3: WHERE
Retrieve all available vehicles of a specific type (e.g., car).  
Refer `queries.sql`.

### Query 4: GROUP BY + HAVING
Count total bookings per vehicle and show vehicles with more than 2 bookings.  
Refer `queries.sql`.

---

## ERD (Entity-Relationship Diagram)
- Users 1:N Bookings  
- Vehicles 1:N Bookings  
- Foreign keys: Bookings.user_id → Users.user_id, Bookings.vehicle_id → Vehicles.vehicle_id  
- Enum values: role = (Customer, Admin), status = (available, rented, pending, completed, confirmed, maintenance)  
- ERD Link: [drawsql Public Link](https://drawsql.app/teams/astra-mathews/diagrams/vehicle-rental-system)

---

## Submission
- **GitHub Repository**: [Your GitHub Repo Link](https://github.com/Siiwowowow/B6-A-3-sql)  
  Contains `queries.sql` and `README.md`.
- **Viva Video**: [YouTube/Google Drive Link](https://drive.google.com/file/d/17JTKJiIGUQeMqr13bh9DKBgT3TWkBadj/view?usp=sharing)
  
Part 3: Theory Questions (Viva Practice - Progress, Not Perfection)
Note: Answer the questions in your own words and record them on camera in Bengali or English. Spend about two minutes on each question.

"This video is a safe space to practice - confidence grows every time you speak."

Question 1
What is a foreign key and why is it important in relational databases?

Question 2
What is the difference between WHERE and HAVING clauses in SQL?

Question 3
What is a primary key and what are its characteristics?

Question 4
What is the difference between INNER JOIN and LEFT JOIN in SQL?