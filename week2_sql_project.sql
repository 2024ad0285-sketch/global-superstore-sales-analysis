USE week2_project;

CREATE TABLE sales (
    order_id INT,
    customer_name VARCHAR(100),
    order_date DATE,
    category VARCHAR(100),
    sub_category VARCHAR(100),
    product_name VARCHAR(150),
    quantity INT,
    unit_price DECIMAL(10,2),
    total_price DECIMAL(10,2),
    region VARCHAR(100)
);
SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;
LOAD DATA LOCAL INFILE 'C:\Users\karth\OneDrive\Desktop\week2_sales.csv'
INTO TABLE sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
SHOW VARIABLES LIKE 'secure_file_priv';
USE week2_project;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/week2_sales.csv'
INTO TABLE sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM sales;

SELECT * FROM sales LIMIT 10;

SELECT customer_name
FROM sales;

SELECT *
FROM sales
WHERE region = 'East';

SELECT region, SUM(total_price) AS total_sales
FROM sales
GROUP BY region
ORDER BY total_sales DESC;

SELECT category, COUNT(*) AS total_orders
FROM sales
GROUP BY category
ORDER BY total_orders DESC;

SELECT product_name, unit_price
FROM sales
ORDER BY unit_price DESC
LIMIT 10;

SELECT customer_name,
       SUM(total_price) AS total_spent
FROM sales
GROUP BY customer_name
ORDER BY total_spent DESC;

SELECT category,
       AVG(total_price) AS average_sales
FROM sales
GROUP BY category
ORDER BY average_sales DESC;

SELECT customer_name,
       SUM(total_price) AS total_spent
FROM sales
GROUP BY customer_name
HAVING SUM(total_price) > 5000
ORDER BY total_spent DESC;

SELECT order_id,
       total_price,
       CASE
           WHEN total_price >= 5000 THEN 'High'
           WHEN total_price >= 2000 THEN 'Medium'
           ELSE 'Low'
       END AS sales_category
FROM sales;

SELECT customer_name,
       SUM(total_price) AS total_spent
FROM sales
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 10;