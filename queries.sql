/*********************************************************************
 * Vehicle Rental SQL Queries
 * Author: Your Name
 * Description: SQL queries for Vehicle Rental Management System
 *********************************************************************/

/*------------------------------------------------------------
  Query 1: Get all bookings with customer and vehicle names
------------------------------------------------------------*/
SELECT 
    b.booking_id,                   -- Booking ID
    u.name AS customer_name,        -- Customer Name
    v.name AS vehicle_name,         -- Vehicle Name
    b.start_date,                   -- Booking Start Date
    b.end_date,                     -- Booking End Date
    b.status                        -- Booking Status
FROM Bookings b
INNER JOIN Users u ON b.user_id = u.user_id        -- Link booking to user
INNER JOIN Vehicles v ON b.vehicle_id = v.vehicle_id -- Link booking to vehicle
ORDER BY b.booking_id;                            -- Sort by booking ID


/*------------------------------------------------------------
  Query 2: Find vehicles that have never been booked
------------------------------------------------------------*/
SELECT *
FROM Vehicles v
WHERE NOT EXISTS (
    SELECT 1
    FROM Bookings b
    WHERE b.vehicle_id = v.vehicle_id             -- Check if vehicle exists in bookings
);


/*------------------------------------------------------------
  Query 3: Get all available vehicles of type 'car'
------------------------------------------------------------*/
SELECT *
FROM Vehicles
WHERE type = 'car'                               -- Filter by type
  AND status = 'available';                      -- Only available vehicles


/*------------------------------------------------------------
  Query 4: Count bookings per vehicle and show vehicles with >2 bookings
------------------------------------------------------------*/
SELECT 
    v.name AS vehicle_name,                        -- Vehicle Name
    COUNT(b.booking_id) AS total_bookings          -- Total number of bookings
FROM Vehicles v
INNER JOIN Bookings b ON v.vehicle_id = b.vehicle_id  -- Join bookings to vehicle
GROUP BY v.name                                     -- Group by vehicle
HAVING COUNT(b.booking_id) > 2;                    -- Only vehicles with more than 2 bookings
