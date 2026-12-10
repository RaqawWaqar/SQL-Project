# 🚗 Vehicle Rental Management System

**DBMS Project – MySQL 8.0**

A Vehicle Rental Management System developed as a group Database Management System (DBMS) academic project using MySQL 8.0.

## 📌 Project Overview

The Vehicle Rental Management System is designed to manage the basic database operations of a vehicle rental business. It stores and organizes information about customers, vehicle categories, vehicles, rental bookings, and payments.

This project demonstrates how SQL can be used to create, manage, retrieve, update, and delete data in a relational database.

## 🎯 Project Objectives

- Create and manage a vehicle rental database.
- Store customer information.
- Manage different vehicle categories.
- Maintain vehicle information, including brand, model, and rental price.
- Track vehicle availability and maintenance status.
- Record customer rental bookings.
- Manage rental start and expected return dates.
- Store payment information.
- Generate useful reports using SQL queries.
- Improve data organization and retrieval using database indexes.

## 🛠️ Technologies Used

- **Database:** MySQL 8.0
- **Language:** SQL
- **Platform:** MySQL Workbench

## 🗂️ Database Tables

This project contains 5 tables:

| No. | Table Name      | Description                                  |
| --- | --------------- | -------------------------------------------- |
| 1   | Customer        | Stores customer information                  |
| 2   | VehicleCategory | Stores different vehicle categories          |
| 3   | Vehicle         | Stores vehicle information and rental prices |
| 4   | Rental          | Stores customer rental booking information   |
| 5   | Payment         | Stores payment information                   |

### 🚘 Vehicle Categories

The system supports four types of vehicles:

1. Private Car
2. SUV (Sports Utility Vehicle)
3. Two-Wheeler Vehicle
4. Passenger Van

## ✨ Main Features

- Customer information management
- Vehicle category management
- Vehicle information and price management
- Vehicle availability tracking
- Vehicle maintenance status tracking
- Customer rental booking management
- Rental period tracking
- Expected and actual return date management
- Rental status tracking
- Payment information management
- Vehicle searching and filtering
- Rental booking information retrieval
- Payment and rental record tracking
- Database indexing for improved data retrieval

## 📊 SQL Concepts Used

- CREATE DATABASE
- CREATE TABLE
- INSERT INTO
- SELECT
- WHERE
- INNER JOIN
- PRIMARY KEY
- FOREIGN KEY
- AUTO_INCREMENT
- UNIQUE
- NOT NULL
- DEFAULT
- CHECK
- CREATE INDEX
- SUM()
- UPDATE
- DELETE

## 🚀 How to Run the Project

1. Install MySQL 8.0 and open MySQL Workbench.
2. Open the `Vehicle-Rental-Management-System.sql` file.
3. Connect to your MySQL server.
4. Execute the SQL script.
5. The database `VehicleRentalDB` will be created.
6. The tables and sample data will be inserted.
7. Run the SQL queries to view and manage the database information.

## 📁 Project Structure

```text
Vehicle-Rental-Management-System/
│
├── README.md
│
└── VehicleRentalDB-Project/
    │
    └── Vehicle-Rental-Management-System.sql
```

## 👥 Project Team Members & Contributions

This project was completed as a group project by the following members:

| Team Member      | Student ID | Contributions                                                                                                                |
| ---------------- | ---------- | ---------------------------------------------------------------------------------------------------------------------------- |
| Waqar Kamal      | 2025152    | Creating the database, designing the five tables, defining constraints and relationships, and inserting initial sample data. |
| Apurba Das       | 2025142    | Creating database indexes, executing SQL SELECT queries, displaying customer and vehicle information, and performing JOIN operations to retrieve rental booking details.                                                                               |
| Musfiqur Rohoman | [ID]       | Developed SQL queries for rental history, payment records, vehicle availability, revenue calculation, and frequently rented vehicle analysis.                                 |

### Individual Responsibilities

- **Waqar Kamal – 2025152:** Responsible for creating the VehicleRentalDB database, designing and creating the five database tables (Customer, VehicleCategory, Vehicle, Rental, and Payment), defining primary keys, foreign keys, and other constraints, and inserting sample customer, vehicle category, and vehicle records into the database.
- **Apurba Das– 2025142:** Responsible for creating database indexes to improve data retrieval efficiency, executing SQL SELECT queries to display customer information and vehicle categories, performing INNER JOIN operations to retrieve vehicle and rental booking information from multiple tables, and displaying rental start and expected return dates.
- **Musfiqur Rohoman– [ID]\:** Responsible for retrieving and analyzing rental and payment data, tracked vehicle availability, calculated total rental revenue, and identified the most frequently rented vehicles.

## 📌 Project Information

- **Project Name:** Vehicle Rental Management System
- **Project Type:** Database Management System (DBMS) Project
- **Database:** MySQL 8.0
- **Project Work:** Group Project

## 📌 Conclusion

This project provides practical experience in database design and SQL operations. It demonstrates how a relational database can be used to organize and manage vehicle rental information efficiently.

The system helps maintain customer records, manage vehicle categories, track rental bookings, monitor vehicle availability, and store payment information.

Through this project, we gained practical knowledge of relational database concepts, SQL queries, table relationships, constraints, and database indexing.

**Thank you for visiting our project!**

  
