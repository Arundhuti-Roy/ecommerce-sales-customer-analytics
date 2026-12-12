-- E-COMMERCE SALES & CUSTOMER ANALYTICS --


-- 01_database_setup

CREATE DATABASE IF NOT EXISTS ecommerce_analytics;
USE ecommerce_analytics;


-- 01A_create_raw_import_table

CREATE TABLE IF NOT EXISTS ecommerce_analytics.online_retail_import (
    InvoiceNo VARCHAR(20),
    StockCode VARCHAR(50),
    Description TEXT,
    Quantity INT,
    InvoiceDate VARCHAR(30),
    UnitPrice DECIMAL(10,2),
    CustomerID VARCHAR(20),
    Country VARCHAR(100)
);



-- 02_import_raw_data

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Online Retail.csv'
INTO TABLE ecommerce_analytics.online_retail_import
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    @CustomerID,
    Country
)
SET CustomerID = NULLIF(@CustomerID, '');

-- Verify the import by counting the records
SELECT COUNT(*) AS total_rows
FROM ecommerce_analytics.online_retail_import;


