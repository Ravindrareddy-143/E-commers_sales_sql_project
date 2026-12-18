-- BASIC SQL PROJECT: E-COMMERCE SALES ANALYSIS
-- Database: MySQL 8.0+
-- Dataset: ecommerce_sales.csv
-- Beginner concepts: SELECT, WHERE, ORDER BY, GROUP BY, HAVING,
-- COUNT, SUM, AVG, MIN, MAX, DISTINCT, LIMIT.



CREATE DATABASE IF NOT EXISTS ecommerce_sales_basic;
USE ecommerce_sales_basic;



-- Create table
DROP TABLE IF EXISTS ecommerce_sales;
CREATE TABLE ecommerce_sales (
    Order_ID VARCHAR(20) PRIMARY KEY,
    Order_Date DATE,
    Customer_ID VARCHAR(20),
    Product VARCHAR(100),
    Category VARCHAR(60),
    Region VARCHAR(30),
    Sales_Channel VARCHAR(40),
    Quantity INT,
    Unit_Price DECIMAL(12,2),
    Discount DECIMAL(5,2),
    Revenue DECIMAL(14,2),
    Cost DECIMAL(14,2),
    Profit DECIMAL(14,2)
);



-- Import the CSV into this table using MySQL Workbench:
-- Schemas > ecommerce_sales_basic > Tables > right-click ecommerce_sales
-- > Table Data Import Wizard > select ecommerce_sales.csv
-- Map all 13 columns and import.



-- PROBLEM 1: Display all sales records.
SELECT * FROM ecommerce_sales;



-- PROBLEM 2: Display only the product name, category and revenue.
SELECT Product, Category, Revenue
FROM ecommerce_sales;



-- PROBLEM 3: Find the total number of orders.
SELECT COUNT(*) AS Total_Orders
FROM ecommerce_sales;



-- PROBLEM 4: Find the total number of unique customers.
SELECT COUNT(DISTINCT Customer_ID) AS Total_Customers
FROM ecommerce_sales;



-- PROBLEM 5: Calculate total revenue.
SELECT SUM(Revenue) AS Total_Revenue
FROM ecommerce_sales;



-- PROBLEM 6: Calculate total profit.
SELECT SUM(Profit) AS Total_Profit
FROM ecommerce_sales;



-- PROBLEM 7: Find the average order revenue.
SELECT AVG(Revenue) AS Average_Revenue
FROM ecommerce_sales;



-- PROBLEM 8: Find the highest revenue from a single record.
SELECT MAX(Revenue) AS Highest_Revenue
FROM ecommerce_sales;



-- PROBLEM 9: Find the lowest revenue from a single record.
SELECT MIN(Revenue) AS Lowest_Revenue
FROM ecommerce_sales;



-- PROBLEM 10: Display orders from the South region.
SELECT *
FROM ecommerce_sales
WHERE Region = 'South';



-- PROBLEM 11: Find orders where revenue is greater than 50000.
SELECT Order_ID, Product, Revenue
FROM ecommerce_sales
WHERE Revenue > 50000;



-- PROBLEM 12: Display products belonging to the Electronics category.
SELECT Product, Category, Revenue
FROM ecommerce_sales
WHERE Category = 'Electronics';



-- PROBLEM 13: Display all records with a discount greater than 10%.
-- Discount is stored as a fraction: 0.10 means 10%.
SELECT Order_ID, Product, Discount, Revenue
FROM ecommerce_sales
WHERE Discount > 0.10;



-- PROBLEM 14: Display the 10 highest-revenue records.
SELECT Order_ID, Product, Revenue
FROM ecommerce_sales
ORDER BY Revenue DESC
LIMIT 10;



-- PROBLEM 15: Display products in alphabetical order.
SELECT DISTINCT Product
FROM ecommerce_sales
ORDER BY Product ASC;



-- PROBLEM 16: Find total revenue for each product.
SELECT Product, SUM(Revenue) AS Total_Revenue
FROM ecommerce_sales
GROUP BY Product
ORDER BY Total_Revenue DESC;



-- PROBLEM 17: Find total profit for each category.
SELECT Category, SUM(Profit) AS Total_Profit
FROM ecommerce_sales
GROUP BY Category
ORDER BY Total_Profit DESC;



-- PROBLEM 18: Find total sales for each region.
SELECT Region, SUM(Revenue) AS Total_Sales
FROM ecommerce_sales
GROUP BY Region
ORDER BY Total_Sales DESC;



-- PROBLEM 19: Count orders in each sales channel.
SELECT Sales_Channel, COUNT(*) AS Number_Of_Orders
FROM ecommerce_sales
GROUP BY Sales_Channel
ORDER BY Number_Of_Orders DESC;



-- PROBLEM 20: Find categories with total revenue greater than 1000000.
SELECT Category, SUM(Revenue) AS Total_Revenue
FROM ecommerce_sales
GROUP BY Category
HAVING SUM(Revenue) > 1000000
ORDER BY Total_Revenue DESC;
