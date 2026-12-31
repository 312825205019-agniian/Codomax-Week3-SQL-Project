# Codomax-Week3-SQL-Project
# Codomax Week 3 – Business Data Analysis Using SQL

## Project Overview

This project was completed as part of the Codomax internship – Week 3.

The objective of this project is to analyze business data using SQL and extract meaningful insights about customers, products, orders, and sales performance.

MySQL was used to create the database, manage business records, and perform data analysis.

## Tools and Technologies Used

- MySQL
- MySQL Workbench
- SQL
- GitHub

## Database Name

`codomax_business`

## Database Structure

The project contains three tables:

### 1. Customers

Stores customer information.

| Column | Description |
|---|---|
| customer_id | Unique customer ID |
| customer_name | Customer name |
| email | Customer email |
| city | Customer city |

### 2. Products

Stores product information.

| Column | Description |
|---|---|
| product_id | Unique product ID |
| product_name | Product name |
| category | Product category |
| price | Product price |
| stock | Available stock |

### 3. Orders

Stores customer order information.

| Column | Description |
|---|---|
| order_id | Unique order ID |
| customer_id | Customer ID |
| product_id | Product ID |
| quantity | Ordered quantity |
| order_date | Date of order |
| status | Order status |

## SQL Concepts Covered

1. CREATE DATABASE
2. CREATE TABLE
3. INSERT INTO
4. SELECT
5. WHERE
6. ORDER BY
7. LIMIT
8. COUNT()
9. SUM()
10. AVG()
11. MAX() and MIN()
12. GROUP BY
13. INNER JOIN

## Business Analysis Performed

- Retrieved customer and product information.
- Filtered customers based on city.
- Sorted products based on price.
- Calculated total orders.
- Calculated total quantity sold.
- Identified the highest and lowest product prices.
- Analyzed order status.
- Identified best-selling products.
- Calculated total business revenue.
- Analyzed customer-wise spending.

## Key Business Insights

Based on the sample business dataset:

| Metric | Result |
|---|---:|
| Total Customers | 5 |
| Total Products | 5 |
| Total Orders | 7 |
| Total Quantity Sold | 12 |
| Total Revenue | ₹113,100 |
| Completed Revenue | ₹107,000 |
| Pending Revenue | ₹6,100 |

## Project Files

- `codomax_business_analysis.sql` – SQL database creation, data insertion, and analysis queries.
- `README.md` – Project documentation.

## Learning Outcomes

Through this project, I gained practical knowledge of:

- Database creation and management.
- Writing and executing SQL queries.
- Retrieving and filtering business information.
- Using aggregate functions.
- Grouping and sorting data.
- Combining multiple tables using JOIN.
- Performing basic business sales analysis.

## Conclusion

This project helped me understand how SQL can be used to manage business databases and analyze sales-related information.

It improved my practical SQL skills and gave me experience in extracting useful business insights from structured data.

**Project:** Codomax Internship – Week 3

**Domain:** Business Data Analysis Using SQL
