-- Create a database named retail_db
create database retail_db;

-- Create a table named raw_sales.
-- Attributes: order_id, customer_id, customer_name, city, product_id, product_name, quantity, unit_price, order_date
create table raw_sales (
	order_id INT,
    customer_id VARCHAR(20),
    customer_name VARCHAR(255),
    city VARCHAR(255),
    product_id VARCHAR(20),
    product_name VARCHAR(255),
    quantity INT,
    unit_price DECIMAL(10,2),
    order_date DATE);

-- 1	Display all sales records.
SELECT * FROM raw_sales;

-- 2	Display unique customer IDs and names.
SELECT DISTINCT customer_id, customer_name
FROM raw_sales;

-- 3	Display unique cities.
SELECT DISTINCT city 
FROM raw_sales;

-- 4	Display customers from Chennai or Coimbatore.
SELECT customer_name, city
FROM raw_sales
WHERE city IN ("Chennai", "Coimbatore");

-- 5	Find orders placed in January 2026.
SELECT order_id, customer_name, product_name, quantity, unit_price, order_date
FROM raw_sales
WHERE order_date BETWEEN "2026-01-01" AND "2026-01-31";

-- 6	Find orders with a quantity greater than one.
SELECT order_id, quantity
FROM raw_sales
WHERE quantity > 1;

-- 7	Calculate the sales amount for each record using quantity × unit_price.
SELECT order_id, customer_name, product_name, (quantity * unit_price) as total_price
FROM raw_sales;

-- 8	Display the top three orders based on sales amount.
SELECT order_id, customer_name, product_name, (quantity * unit_price) as total_price
FROM raw_sales
ORDER BY total_price DESC
LIMIT 3;