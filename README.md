# HOTEL_RESERVATION_SYSTEM
HOTEL RESERVATION SYSTEM DATABASE PROJECT DEVELOPED BY MYSQL
# Hotel Reservation System

## Project Overview

The **Hotel Reservation System** is a relational database project developed using **MySQL** and **MySQL Workbench**. The purpose of this project is to organize and manage hotel reservation data, including customer information, room details, reservations, and additional hotel services.

The database uses primary keys, foreign keys, and table relationships to maintain structured and connected data. SQL queries are used to retrieve and analyze information stored in the database.

## Technologies Used

- MySQL
- MySQL Workbench
- SQL

## Database Structure

The database consists of six tables:

| Table Name | Description |
|---|---|
| `customers` | Stores customer information. |
| `room_types` | Stores the different types of rooms. |
| `rooms` | Stores hotel room information. |
| `reservations` | Stores customer reservation details. |
| `services` | Stores the services offered by the hotel. |
| `reservation_services` | Connects reservations with the services associated with them. |

## Database Relationships

The database contains the following relationships:

- **Customers → Reservations:** One-to-Many. One customer can make multiple reservations.
- **Room Types → Rooms:** One-to-Many. One room type can be assigned to multiple rooms.
- **Rooms → Reservations:** One-to-Many. A room can be associated with multiple reservations over time.
- **Reservations → Reservation Services:** One-to-Many. A reservation can have multiple associated services.
- **Services → Reservation Services:** One-to-Many. A service can be associated with multiple reservations.

The `reservation_services` table acts as a junction table, creating a **Many-to-Many relationship** between reservations and services.

## Sample Data

The database contains 62 records across its six tables:

| Table | Number of Records |
|---|---:|
| Customers | 10 |
| Room Types | 4 |
| Rooms | 12 |
| Reservations | 15 |
| Services | 6 |
| Reservation Services | 15 |
| **Total** | **62** |

## SQL Implementation

The project includes 18 SQL queries demonstrating how to retrieve and work with relational database information.

The queries are included in the project files and demonstrate SQL operations and concepts such as:

- SELECT statements
- Filtering data using WHERE
- Sorting results
- JOIN operations
- Working with related tables
- Retrieving information from multiple tables

## Project Files

The repository contains the following project materials:

- `01_create_tables.sql` – SQL script for creating the database tables and relationships.
- `02_insert_data.sql` – SQL script for inserting sample records.
- `03_queries.sql` – SQL script containing the project's SQL queries.
- ER diagram – Visual representation of the database structure and relationships.
- Screenshots – Images showing database tables, records, queries, and results.
- Project Report – Documentation of the database design, implementation, results, and conclusion.

## How to Run the Project

To run the database project using MySQL Workbench:

1. Open MySQL Workbench and connect to your MySQL server.
2. Open `01_create_tables.sql` and execute the script to create the database and tables.
3. Open `02_insert_data.sql` and execute the script to insert the sample data.
4. Open `03_queries.sql` and execute the queries to view the results.

**Important:** Execute the scripts in the order shown above.

## Project Demonstration

A video demonstration of the Hotel Reservation System is available below:

[Watch Project Demonstration](https://youtu.be/TIvjByp4cxk)

## Project Repository

[GitHub – Hotel Reservation System](https://github.com/farhannajaf/HOTEL_RESERVATION_SYSTEM)

## Conclusion

This project demonstrates the practical application of relational database concepts using MySQL. It covers database creation, table design, primary and foreign keys, relationships, sample data insertion, and SQL queries.

The project provided practical experience in designing and implementing a structured relational database system.
