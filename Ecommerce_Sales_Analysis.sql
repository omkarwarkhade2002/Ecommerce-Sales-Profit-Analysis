CREATE DATABASE Ecommerce_Sales;
SHOW DATABASES;
USE Ecommerce_Sales;

CREATE TABLE Orders (
    Row_ID INT PRIMARY KEY,
    Order_ID VARCHAR(30),
    Order_Date DATE,
    Ship_Date DATE,
    Ship_Mode VARCHAR(30),
    Customer_ID VARCHAR(30),
    Customer_Name VARCHAR(100),
    Segment VARCHAR(30),
    Country VARCHAR(50),
    City VARCHAR(100),
    State VARCHAR(100),
    Postal_Code VARCHAR(20),
    Region VARCHAR(30),
    Product_ID VARCHAR(30),
    Category VARCHAR(50),
    Sub_Category VARCHAR(50),
    Product_Name VARCHAR(255),
    Sales DECIMAL(12,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(12,2)
);

SHOW TABLES;
DESCRIBE Orders;
SELECT COUNT(*) 
FROM Orders;
SHOW CREATE TABLE Orders;
SHOW COLUMNS FROM Orders;

SELECT COUNT(*) FROM Orders;
SELECT COUNT(*) FROM Orders_Import;
SELECT * FROM Orders_Import LIMIT 5;
SELECT MAX(Row_ID), MIN(Row_ID) FROM Orders_Import;
DESCRIBE Orders_Import;
SHOW COLUMNS FROM Orders_Import;

SELECT MAX(`Row ID`), MIN(`Row ID`)
FROM Orders_Import;

SELECT COUNT(DISTINCT `Row ID`)
FROM Orders_Import;

SELECT `Row ID`
FROM Orders_Import
ORDER BY `Row ID`;

SELECT COUNT(*) 
FROM Orders_Import
WHERE `Row ID` BETWEEN 1 AND 1031;

SELECT `Row ID`
FROM Orders_Import
WHERE `Row ID` BETWEEN 1000 AND 1100
ORDER BY `Row ID`;

SELECT COUNT(*) FROM Orders_Import;

SELECT COUNT(*)
FROM Orders_Import
WHERE `Row ID` BETWEEN 1 AND 9994;

SELECT 
    MIN(`Row ID`),
    MAX(`Row ID`),
    COUNT(DISTINCT `Row ID`),
    COUNT(*)
FROM Orders_Import;

SELECT `Row ID`
FROM Orders_Import
WHERE `Row ID` IS NULL;

SELECT COUNT(*) AS Total_Records
FROM Orders_Import;

SELECT MAX(`Row ID`), COUNT(*)
FROM Orders_Import;

SELECT COUNT(*) FROM Orders_Import;

SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM Orders_Import;

SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Orders_Import
GROUP BY Category
ORDER BY Total_Sales DESC;

SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Orders_Import
GROUP BY Region
ORDER BY Total_Sales DESC;

SELECT
    `Product Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM Orders_Import
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;

SHOW COLUMNS FROM Orders_Import;

SELECT
    `Customer Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM Orders_Import
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT
    DATE_FORMAT(`Order Date`, '%Y-%m') AS Month,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM Orders_Import
GROUP BY Month
ORDER BY Month;

SELECT
    Discount,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Orders_Import
GROUP BY Discount
ORDER BY Discount;

SELECT
    `Ship Mode`,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Orders_Import
GROUP BY `Ship Mode`
ORDER BY Total_Sales DESC;

