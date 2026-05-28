# SQL_Project

# Online Bookstore Database Management System

## Project Overview

The **Online Bookstore Database Management System** is a MySQL-based project designed to simulate a real-world online bookstore platform. The system manages books, authors, customers, orders, payments, and sales analysis using structured relational database concepts.

This project demonstrates database design, normalization, querying, automation, and analytical reporting using MySQL Workbench.

---

## Tools & Technologies Used

* MySQL
* MySQL Workbench
* SQL
* Relational Database Management System (RDBMS)

---

## Database Description

### Database Characteristics

* Number of Tables: **6**
* Database Type: **Relational Database**
* Tool Used: **MySQL Workbench**

### Core Entities

* Authors
* Books
* Customers
* Orders
* Order_Items
* Payments

---

## Database Tables

### Authors

* `author_id`
* `name`

### Books

* `book_id`
* `title`
* `price`
* `author_id`
* `category_id`
* `metadata`

### Customers

* `customer_id`
* `name`
* `email`

### Orders

* `order_id`
* `customer_id`
* `order_date`

### Order_Items

* `item_id`
* `order_id`
* `book_id`
* `quantity`

### Payments

* `payment_id`
* `order_id`
* `amount`
* `payment_date`
* `payment_method`

---

## SQL Concepts Used

### DDL Commands

* CREATE DATABASE
* CREATE TABLE
* PRIMARY KEY
* FOREIGN KEY
* CONSTRAINTS

### DML Commands

* INSERT
* UPDATE
* DELETE

### SQL Functions

* COUNT()
* SUM()
* AVG()
* CONCAT()
* UPPER()
* LENGTH()

### Advanced SQL Concepts

* INNER JOIN
* LEFT JOIN
* GROUP BY
* HAVING
* ORDER BY
* LIMIT
* SUBQUERIES
* STORED PROCEDURES
* TRIGGERS
* JSON_EXTRACT()
* INDEXING

---

## Project Objectives

### Database Design & Normalization

* Created normalized relational tables
* Applied primary and foreign key constraints
* Maintained data consistency

### Data Manipulation & Analysis

* Calculated total and average sales
* Identified top-selling books
* Analyzed monthly order trends

### Query Optimization & Reporting

* Used joins and subqueries for data analysis
* Generated analytical reports
* Compared category-wise performance

### Automation

* Implemented stored procedures
* Created triggers for validation
* Automated database operations

---

## Features Implemented

* Customer order management
* Book inventory tracking
* Payment management
* Sales analysis
* Customer behavior analysis
* Category-wise performance reporting
* Data validation using triggers
* JSON metadata handling

---

## Data Cleaning & Validation

* Prevented NULL values in key fields
* Enforced foreign key consistency
* Restricted negative quantities using triggers
* Validated prices and payment totals

---

## Workflow in MySQL Workbench

1. Create database schema
2. Execute table creation scripts
3. Insert sample data
4. Run analysis queries
5. Test stored procedures and triggers
6. Capture project screenshots

---

## Analytical Insights

* Most active customers
* Top-selling books
* Monthly sales trends
* Category-wise performance
* Revenue analysis

---

## Project Structure

```bash
Online-Bookstore-DBMS/
│
├── README.md
├── database_schema.sql
├── queries.sql
├── stored_procedures.sql
├── triggers.sql
├── sample_data.sql
└── screenshots/
```

---

## Future Enhancements

* Add user authentication
* Develop frontend integration
* Implement recommendation system
* Create real-time analytics dashboard
* Add API integration

---

## Learning Outcomes

Through this project, I gained hands-on experience in:

* Relational database design
* SQL query writing
* Data analysis using SQL
* Database normalization
* Stored procedures & triggers
* Query optimization
* MySQL Workbench operations

---

## Author

**N. Shiva Sai**

---

## Conclusion

This project demonstrates a complete implementation of a relational database system using MySQL. It showcases schema design, normalization, SQL querying, automation, validation, and analytical reporting in a real-world online bookstore scenario.
