# Basic SQL Project – E-Commerce Sales Analysis

## Project description
A beginner-friendly SQL project that analyzes e-commerce sales data using basic MySQL queries. The project answers simple business questions about orders, customers, products, revenue, profit, categories, regions and sales channels.

## Dataset
- File: `ecommerce_sales.csv`
- Rows: 1,200
- Columns: 13
- Unique orders: 1,200
- Unique customers: 246
- Date range: 2024-01-02 to 2025-12-31

## Tools
- MySQL
- MySQL Workbench

## SQL concepts used
- SELECT and DISTINCT
- WHERE
- ORDER BY
- LIMIT
- GROUP BY
- HAVING
- COUNT, SUM, AVG, MIN and MAX

## Files
- `ecommerce_sales.csv` – dataset
- `basic_ecommerce_sales_queries.sql` – table creation and 20 beginner-level problem statements with SQL queries

## How to run
1. Open MySQL Workbench and connect to your MySQL Server.
2. Open `basic_ecommerce_sales_queries.sql`.
3. Run the database and table creation statements.
4. Import `ecommerce_sales.csv` into the `ecommerce_sales` table using **Table Data Import Wizard**.
5. Run the queries one by one and review the result grids.

## Problem statements
1. Display all sales records.
2. Display product name, category and revenue.
3. Find the total number of orders.
4. Find the number of unique customers.
5. Calculate total revenue.
6. Calculate total profit.
7. Find average revenue per record.
8. Find the highest revenue.
9. Find the lowest revenue.
10. Display orders from the South region.
11. Find records with revenue greater than 50,000.
12. Display Electronics category records.
13. Find records with a discount greater than 10%.
14. Display the 10 highest-revenue records.
15. Display product names alphabetically.
16. Calculate total revenue for each product.
17. Calculate total profit for each category.
18. Calculate total sales for each region.
19. Count orders in each sales channel.
20. Find categories with revenue greater than 1,000,000.

## Portfolio description
**E-Commerce Sales Analysis | SQL (Beginner Project)**  
Analyzed an e-commerce sales dataset using basic MySQL queries. Used filtering, sorting, aggregate functions and grouping to answer business questions about revenue, profit, customers, products, categories, regions and sales channels.

## Note
The dataset does not specify a currency, so monetary amounts are shown without assuming INR or USD. Discount values are stored as fractions (for example, 0.10 represents 10%).
