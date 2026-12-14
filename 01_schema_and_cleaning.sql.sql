CREATE DATABASE superstore_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE superstore_db;

-- 2. Table create karo
CREATE TABLE superstore_orders (
    row_id INT PRIMARY KEY,
    order_id VARCHAR(50),
    order_date VARCHAR(20),
    ship_date VARCHAR(20),
    ship_mode VARCHAR(30),
    customer_id VARCHAR(30),
    customer_name VARCHAR(100),
    segment VARCHAR(30),
    postal_code VARCHAR(20),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    region VARCHAR(50),
    market VARCHAR(30),
    product_id VARCHAR(30),
    category VARCHAR(30),
    sub_category VARCHAR(30),
    product_name VARCHAR(255),
    sales DECIMAL(10, 2),
    quantity INT,
    discount DECIMAL(5, 2),
    profit DECIMAL(10, 2),
    shipping_cost DECIMAL(10, 2),
    order_priority VARCHAR(20)
);

LOAD DATA INFILE 'C:/Users/HP/Downloads/Global_Superstore(CSV).csv'
INTO TABLE superstore_orders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- 4. Count verify karo
SELECT COUNT(*) AS total_records FROM superstore_orders;
SHOW VARIABLES LIKE 'secure_file_priv';

USE superstore_db;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Global_Superstore(CSV).csv'
INTO TABLE superstore_orders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS total_records FROM superstore_orders;


USE superstore_db;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Global_Superstore(CSV).csv'
INTO TABLE superstore_orders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS total_records FROM superstore_orders;
USE superstore_db;
SET SQL_SAFE_UPDATES = 0;

SELECT * FROM superstore_orders LIMIT 5;

