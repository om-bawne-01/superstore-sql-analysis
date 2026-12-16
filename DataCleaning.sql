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
select * from superstore_orders;
USE superstore_db;
SET SQL_SAFE_UPDATES = 0;

-- DUPLICATE FINDING IN SQL 

select order_id,product_id,count(*)as duplicate_count
from superstore_orders 
group by order_id,product_id
having duplicate_count > 1;
select * from superstore_orders where product_id ="OFF-PA-6430";
SELECT * 
FROM superstore_orders
WHERE order_id = 'CA-2014-AB10060140-41884' 
  AND product_id = 'OFF-PA-6430';
  
  -- DUPLICATE ROW YA NHI HAI YE SELF JOIN LGAKAR CHECK KIYA 
  
  DELETE t1 
FROM superstore_orders t1
JOIN superstore_orders t2 
  ON t1.order_id = t2.order_id 
 AND t1.product_id = t2.product_id
 AND t1.sales = t2.sales
 AND t1.quantity = t2.quantity
 AND t1.row_id > t2.row_id;
 
 select count(*) from superstore_orders;
 
 
 -- CHANGING TEXT FORMAT TO SQL STANDARD DATE FORMAT 

update superstore_orders 
set 
order_date = str_to_date(order_date,'%m/%d/%Y'),
ship_date = str_to_date(ship_date,'%m/%d/%Y');
 
 
 
 -- // CHEKING CURRENT DATATYPE 
 
 DESCRIBE superstore_orders;
 
-- // SHIP DATE AND ORDER DATE VARCHAR ME THA TO USSE DATE DATATYPE ME CONVERT KIYA 

 alter table superstore_orders 
 modify column order_date DATE,
 modify column ship_date DATE;
 
 SELECT COUNT(*) AS blank_count
FROM superstore_orders
WHERE postal_code IS NULL OR TRIM(postal_code) = '';

SELECT * FROM SUPERSTORE_ORDERS;

-- Fixing blanck Values 

UPDATE SUPERSTORE_ORDERS SET POSTAL_CODE = 'Not Available' where postal_code is null or trim(postal_code)="";
select postal_code from superstore_orders;



