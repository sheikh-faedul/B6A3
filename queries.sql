-- create three table given below and than answer the queries also

-- Create users table
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(50) UNIQUE NOT NULL, 
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    role VARCHAR(10) NOT NULL CHECK (role IN ('admin', 'customer'))
);
-- Create Vehicles Table
CREATE TABLE vehicles (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    type VARCHAR(10) NOT NULL CHECK (type IN ('car', 'bike', 'truck')),
    model VARCHAR(50) NOT NULL,
    registration_number VARCHAR(50) UNIQUE NOT NULL, 
    price_per_day DECIMAL(10, 2) NOT NULL, 
    availability_status VARCHAR(20) DEFAULT 'available' CHECK (availability_status IN ('available', 'rented', 'maintenance'))
);

-- Create Bookings Table
CREATE TABLE bookings (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    vehicle_id INTEGER NOT NULL REFERENCES vehicles(id)  ON DELETE CASCADE,
    start_date TIMESTAMP NOT NULL,
    end_date TIMESTAMP NOT NULL,
    total_cost DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'confirmed', 'completed', 'cancelled'))
);

-- 1 Query : JOIN
SELECT 
    b.id AS booking_id,
    u.name AS customer_name,
    v.name AS vehicle_name,
    b.start_date,
    b.end_date,
    b.total_cost
FROM bookings b
INNER JOIN users AS u ON b.user_id = u.id
INNER JOIN vehicles AS v ON b.vehicle_id = v.id;

-- 2 Query : EXISTS

SELECT *
FROM vehicles AS v
WHERE NOT EXISTS (
    SELECT 1 
    FROM bookings AS b 
    WHERE b.vehicle_id = v.id
);

-- 3 Query : WHERE

SELECT *
FROM vehicles
WHERE availability_status = 'available' 
AND type = 'car';

-- 4 Query : GROUP BY and HAVING

SELECT 
    v.name AS vehicle_name,
    COUNT(b.id) AS total_bookings
FROM bookings AS b
JOIN vehicles AS v ON b.vehicle_id = v.id
GROUP BY v.id, v.name
HAVING COUNT(b.id) > 2;