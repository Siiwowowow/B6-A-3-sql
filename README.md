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
- ERD Link: [Lucidchart Public Link](YOUR_ERD_LINK_HERE)

---

## Submission
- **GitHub Repository**: [Your GitHub Repo Link](YOUR_REPO_LINK)  
  Contains `queries.sql` and `README.md`.
- **Viva Video**: [YouTube/Google Drive Link](YOUR_VIDEO_LINK)  

---

## Viva Tips
- Foreign key, primary key, joins explain করার জন্য simple examples দেখাও।  
- WHERE filter rows, HAVING filter groups।  
- INNER JOIN = matched only, LEFT JOIN = all left + matched.  
- Confidence & simplicity হলো key.
