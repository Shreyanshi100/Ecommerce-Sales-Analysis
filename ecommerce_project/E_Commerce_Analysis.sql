CREATE DATABASE ecommerce_project;
USE ecommerce_project;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/sales.csv'
INTO TABLE sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SELECT COUNT(*) FROM sales;
SELECT 
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM sales;
SELECT 
    Category,
    SUM(Sales) AS total_sales
FROM sales
GROUP BY Category
ORDER BY total_sales DESC;
SELECT 
    Category,
    SUM(Profit) AS total_profit
FROM sales
GROUP BY Category
ORDER BY total_profit DESC;
SELECT 
    Region,
    SUM(Sales) AS total_sales
FROM sales
GROUP BY Region
ORDER BY total_sales DESC;
SELECT 
    Customer_ID,
    SUM(Sales) AS total_sales
FROM sales
GROUP BY Customer_ID
ORDER BY total_sales DESC
LIMIT 10;
SELECT 
    DATE_FORMAT(STR_TO_DATE(Order_Date, '%m/%d/%Y'), '%Y-%m') AS month,
    SUM(Sales) AS total_sales
FROM sales
GROUP BY month
ORDER BY month;
SELECT 
    Product_Name,
    SUM(Profit) AS total_profit
FROM sales
GROUP BY Product_Name
ORDER BY total_profit DESC
LIMIT 5;
SELECT 
    Product_Name,
    SUM(Profit) AS total_profit
FROM sales
GROUP BY Product_Name
HAVING total_profit < 0
ORDER BY total_profit;
