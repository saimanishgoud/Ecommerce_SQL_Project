# 🛒 E-Commerce Sales Analytics SQL Project

## 📌 Project Overview

This project demonstrates the design and implementation of a relational database for an e-commerce platform using **MySQL**. It covers database design, data modeling, SQL querying, business analytics, and advanced database concepts.

The objective is to simulate a real-world e-commerce environment where customer, product, order, payment, and review data are stored and analyzed to generate valuable business insights.

This project is designed to strengthen SQL skills and showcase practical database development for data analyst, data engineer, and software engineering interviews.

---

# 🎯 Objectives

* Design a normalized relational database.
* Implement relationships using Primary Keys and Foreign Keys.
* Populate the database with realistic sample data.
* Perform business-oriented SQL analysis.
* Learn and implement advanced SQL concepts.
* Optimize database performance using indexes.
* Automate database operations using stored procedures and triggers.

---

# 🛠 Technologies Used

* MySQL Server 8.x
* MySQL Workbench
* SQL (DDL, DML, DQL)
* Git
* GitHub

---

# 📂 Project Structure

```text
Ecommerce_SQL_Project/
│
├── schema.sql
├── insert_data.sql
├── views.sql
├── procedures.sql
├── triggers.sql
├── indexes.sql
│
├── queries/
│   ├── customer_analysis.sql
│   ├── sales_product_analysis.sql
│   └── advanced_queries.sql
│
├── docs/
│   └── ER_Diagram.png
│
└── README.md
```

---

# 🗂 Database Schema

The project contains the following relational tables:

1. Customers
2. Categories
3. Sellers
4. Products
5. Orders
6. Order_Items
7. Payments
8. Reviews

---

# 🔗 Entity Relationships

* One Customer → Many Orders
* One Order → Many Order Items
* One Category → Many Products
* One Seller → Many Products
* One Product → Many Order Items
* One Customer → Many Reviews
* One Product → Many Reviews
* One Order → One Payment

The complete relationship diagram is available in:

```
docs/ER_Diagram.png
```

---

# 📊 Business Problems Solved

This project answers important business questions such as:

* Who are the top customers by total spending?
* Which products generate the highest revenue?
* Which categories contribute the most sales?
* Which sellers earn the highest revenue?
* Which products have never been ordered?
* What is the monthly revenue trend?
* Which payment method is most frequently used?
* Which customers have never placed an order?
* Which products have the highest ratings?
* Which products require restocking?

---

# 📈 SQL Concepts Demonstrated

## Database Design

* Database Creation
* Table Creation
* Data Types
* Constraints
* Normalization
* Primary Keys
* Foreign Keys

## Basic SQL

* SELECT
* WHERE
* ORDER BY
* LIMIT
* DISTINCT

## Intermediate SQL

* INNER JOIN
* LEFT JOIN
* RIGHT JOIN
* SELF JOIN
* GROUP BY
* HAVING
* Aggregate Functions

## Advanced SQL

* Subqueries
* Correlated Subqueries
* Common Table Expressions (CTEs)
* Window Functions
* ROW_NUMBER()
* RANK()
* DENSE_RANK()
* LAG()
* LEAD()
* PARTITION BY

## Database Objects

* Views
* Stored Procedures
* Triggers
* Indexes

## Performance

* Query Optimization
* EXPLAIN

---

# 📋 Example SQL Reports

The project includes SQL scripts to generate reports such as:

* Customer Analysis
* Product Analysis
* Sales Analysis
* Revenue Analysis
* Seller Performance
* Payment Analysis
* Review Analysis
* Advanced SQL Reports

---

# 📷 Sample Outputs

Example screenshots included in the repository:

* Database Tables
* ER Diagram
* Customer Analysis
* Product Sales
* Monthly Revenue
* Seller Revenue
* Query Execution Results

---

# 🚀 How to Run the Project

## Step 1

Clone the repository.

```bash
git clone <repository-url>
```

## Step 2

Open MySQL Workbench.

## Step 3

Execute:

```
schema.sql
```

to create the database and tables.

## Step 4

Execute:

```
insert_data.sql
```

to populate the database.

## Step 5

Run SQL scripts from the `queries` folder.

---

# 📚 Learning Outcomes

After completing this project, you will understand:

* Relational Database Design
* Data Modeling
* SQL Query Writing
* Multi-table Joins
* Business Analytics Using SQL
* Window Functions
* Stored Procedures
* Triggers
* Indexing
* Query Optimization

---

# 🔮 Future Improvements

Potential enhancements include:

* Generate a larger dataset (1000+ records).
* Build an interactive Power BI dashboard.
* Integrate the database with Python.
* Create REST APIs for database access.
* Add user authentication.
* Implement scheduled reporting.

---

# 👨‍💻 Author

**SAI MANISH GOUD**

Aspiring Machine Learning Engineer | SQL Enthusiast | Data Analytics Learner

---

# ⭐ Acknowledgements

This project was created as a hands-on portfolio project to strengthen SQL fundamentals, database design skills, and business analytics knowledge while preparing for technical interviews and real-world data engineering and analytics roles.
