# Vehicle Rental System – Database Design & SQL Queries

## 📌 Project Overview
This project demonstrates the design and implementation of a **Vehicle Rental System** database.  
It focuses on **ERD design**, **table relationships**, **primary/foreign keys**, and **SQL queries** using real-world business logic.

The system manages:
- Users (Admins & Customers)
- Vehicles (Cars, Bikes, Trucks)
- Bookings (Vehicle rentals by users)

---

## 🎯 Objectives
By completing this project, you will:
- Design an ERD with **1–1, 1–Many, and Many–1** relationships
- Understand **Primary Keys (PK)** and **Foreign Keys (FK)**
- Write SQL queries using:
  - `JOIN`
  - `EXISTS / NOT EXISTS`
  - `WHERE`
  - `GROUP BY` and `HAVING`

---

## 🧩 Database Design

### Tables Included
1. **Users**
2. **Vehicles**
3. **Bookings**

### Relationships
- **One-to-Many**: One User → Many Bookings  
- **Many-to-One**: Many Bookings → One Vehicle  
- **Logical One-to-One**: Each booking connects exactly one user and one vehicle  

---

## 🗄️ Table Structure

### Users
| Column Name | Description |
|------------|-------------|
| user_id (PK) | Unique user identifier |
| role | Admin / Customer |
| name | User full name |
| email | Unique email address |
| password | Encrypted password |
| phone | Contact number |

---

### Vehicles
| Column Name | Description |
|------------|-------------|
| vehicle_id (PK) | Unique vehicle identifier |
| vehicle_name | Vehicle name |
| vehicle_type | Car / Bike / Truck |
| model | Vehicle model |
| registration_number | Unique registration |
| price_per_day | Rental cost per day |
| availability_status | Available / Rented / Maintenance |

---

### Bookings
| Column Name | Description |
|------------|-------------|
| booking_id (PK) | Unique booking ID |
| user_id (FK) | References Users(user_id) |
| vehicle_id (FK) | References Vehicles(vehicle_id) |
| start_date | Rental start date |
| end_date | Rental end date |
| booking_status | Pending / Confirmed / Completed / Cancelled |
| total_cost | Total rental cost |

---

## 📊 ERD Diagram
The ERD visually represents:
- All entities
- PK and FK constraints
- Relationship cardinalities
- Status fields
 
 ERD Diagram in drawsql public link will be share 
