# TechCorp Database Management & Data Analysis Using SQL

## Project Overview
This project focuses on building and analyzing a relational database using SQL. The database, named **TechCorp**, manages business data across six main entities: products, customers, orders, order details, employees, and support tickets.

The project demonstrates fundamental SQL skills, including database creation, table relationships, data insertion, data manipulation, and data analysis to extract meaningful business insights.

## Database Structure

The TechCorp database consists of six tables:

| Table | Description |
|---|---|
| `products` | Stores product information, categories, prices, stock quantities, and discounts. |
| `customer` | Stores customer information, including names, email addresses, phone numbers, and addresses. |
| `orders` | Contains customer order records, order dates, and total amounts. |
| `order_details` | Stores detailed information about products included in each order. |
| `employee` | Contains employee information, including names, contact details, hire dates, and departments. |
| `support_tickets` | Records customer support issues, ticket statuses, and assigned employees. |

## SQL Techniques Applied

The following SQL concepts and techniques were implemented throughout the project:

- **Database & Table Creation:** `CREATE DATABASE`, `CREATE TABLE`
- **Data Definition:** `ALTER TABLE`
- **Data Insertion:** `INSERT INTO`
- **Data Retrieval:** `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`
- **Aggregate Functions:** `SUM()`, `AVG()`, `COUNT()`
- **Table Relationships:** Primary Key, Foreign Key
- **Joins:** `INNER JOIN`, `LEFT JOIN`
- **Grouping & Filtering:** `GROUP BY`, `HAVING`
- **Common Table Expressions:** `WITH (CTE)`
- **Subqueries:** `IN`

## Business Questions & Analysis

The analysis addresses seven business-related questions:

1. **Top Customers by Order Value**  
   Identified the top three customers based on their total order amounts.
2. **Average Order Value per Customer**  
   Calculated the average order amount for each customer.
3. **Employee Support Performance**  
   Identified employees who resolved more than four support tickets.
4. **Products Never Ordered**  
   Found products that have never been included in any order.
5. **Total Sales Revenue**  
   Calculated total revenue generated from product sales using quantity and unit price.
6. **Average Product Price by Category**  
   Identified product categories with an average price greater than $500.
7. **High-Value Customer Orders**  
   Retrieved customers who have placed at least one order worth more than $1,000.

## Repository Structure

```text
TechCorp-SQL-Analysis/
│
├── README.md
│
├── SQL/
│   ├── 01_database_creation.sql
│   ├── 02_data_insertion.sql
│   └── 03_data_analysis.sql
│
└── results/
    └── techcorp_query_result.pdf
```

## Tools & Technologies

- SQL
- PostgreSQL

## Project Objectives

- Understand relational database design and table relationships.
- Practice SQL commands for database and data manipulation.
- Apply SQL queries to retrieve and analyze business data.
- Extract insights from customer transactions, product sales, and employee support activities.

## Conclusion

This project demonstrates the application of SQL in managing relational databases and performing basic business data analysis. Through various SQL queries, the database can be used to examine customer purchasing behavior, sales performance, product availability, and employee support activities.

---

**Project Type:** SQL Database Management & Data Analysis  
**Database Name:** TechCorp
