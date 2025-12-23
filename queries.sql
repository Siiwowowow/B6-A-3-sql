-- ==============================
-- 1. Create Tables
-- ==============================

CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(20),
    role ENUM('Customer', 'Admin')
);

CREATE TABLE Vehicles (
    vehicle_id INT PRIMARY KEY,
    name VARCHAR(50),
    type ENUM('car', 'bike', 'truck'),
    model INT,
    registration_number VARCHAR(20),
    rental_price DECIMAL(10,2),
    status ENUM('available', 'rented', 'maintenance')
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    vehicle_id INT,
    start_date DATE,
    end_date DATE,
    status ENUM('pending', 'confirmed', 'completed'),
    total_cost DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (vehicle_id) REFERENCES Vehicles(vehicle_id)
);

-- ==============================
-- 2. Insert Sample Data
-- ==============================

-- Users
INSERT INTO Users (user_id, name, email, phone, role) VALUES
(1, 'Alice', 'alice@example.com', '1234567890', 'Customer'),
(2, 'Bob', 'bob@example.com', '0987654321', 'Admin'),
(3, 'Charlie', 'charlie@example.com', '1122334455', 'Customer');

-- Vehicles
INSERT INTO Vehicles (vehicle_id, name, type, model, registration_number, rental_price, status) VALUES
(1, 'Toyota Corolla', 'car', 2022, 'ABC-123', 50, 'available'),
(2, 'Honda Civic', 'car', 2021, 'DEF-456', 60, 'rented'),
(3, 'Yamaha R15', 'bike', 2023, 'GHI-789', 30, 'available'),
(4, 'Ford F-150', 'truck', 2020, 'JKL-012', 100, 'maintenance');

-- Bookings
INSERT INTO Bookings (booking_id, user_id, vehicle_id, start_date, end_date, status, total_cost) VALUES
(1, 1, 2, '2023-10-01', '2023-10-05', 'completed', 240),
(2, 1, 2, '2023-11-01', '2023-11-03', 'completed', 120),
(3, 3, 2, '2023-12-01', '2023-12-02', 'confirmed', 60),
(4, 1, 1, '2023-12-10', '2023-12-12', 'pending', 100);

-- ==============================
-- 3. Queries
-- ==============================

-- Query 1: Booking info with customer and vehicle names
SELECT 
    Bookings.booking_id,
    Users.name AS customer_name,
    Vehicles.name AS vehicle_name,
    Bookings.start_date,
    Bookings.end_date,
    Bookings.status
FROM Bookings
JOIN Users ON Bookings.user_id = Users.user_id
JOIN Vehicles ON Bookings.vehicle_id = Vehicles.vehicle_id
ORDER BY Bookings.booking_id;

-- Query 2: Vehicles never booked
SELECT *
FROM Vehicles
WHERE NOT EXISTS (
    SELECT 1
    FROM Bookings
    WHERE Bookings.vehicle_id = Vehicles.vehicle_id
);

-- Query 3: Available vehicles of type 'car'
SELECT *
FROM Vehicles
WHERE type = 'car'
  AND status = 'available';

-- Query 4: Vehicles with more than 2 bookings
SELECT 
    Vehicles.name AS vehicle_name,
    COUNT(Bookings.booking_id) AS total_bookings
FROM Vehicles
JOIN Bookings ON Vehicles.vehicle_id = Bookings.vehicle_id
GROUP BY Vehicles.name
HAVING COUNT(Bookings.booking_id) > 2;
