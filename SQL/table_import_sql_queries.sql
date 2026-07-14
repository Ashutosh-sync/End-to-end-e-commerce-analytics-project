-- =========================================================
-- CREATE DATABASE
-- =========================================================

-- CREATE DATABASE IF NOT EXISTS ecomm_project;
-- USE ecomm_project;

-- Enable LOCAL INFILE (Run once as Administrator)
-- SET GLOBAL local_infile = ON;

-- =========================================================
-- CUSTOMERS TABLE
-- =========================================================

-- CREATE TABLE customers (
--     customer_id VARCHAR(50) PRIMARY KEY,
--     customer_unique_id VARCHAR(50),
--     customer_zip_code_prefix INT,
--     customer_city VARCHAR(50),
--     customer_state VARCHAR(50)
-- );

-- LOAD DATA LOCAL INFILE
-- 'C:/Users/ashut/Desktop/Projects/end-to-end-e-commerce analytics project/Dataset/Raw_dataset/customers_dataset.csv'
-- INTO TABLE customers
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

-- =========================================================
-- GEOLOCATION TABLE
-- =========================================================

-- CREATE TABLE geolocation (
--     geolocation_zip_code_prefix INT,
--     geolocation_lat DECIMAL(10,8),
--     geolocation_lng DECIMAL(10,8),
--     geolocation_city VARCHAR(50),
--     geolocation_state VARCHAR(50)
-- );

-- LOAD DATA LOCAL INFILE
-- 'C:/Users/ashut/Desktop/Projects/end-to-end-e-commerce analytics project/Dataset/Raw_dataset/geolocation_dataset.csv'
-- INTO TABLE geolocation
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

-- =========================================================
-- ORDER_ITEMS TABLE
-- =========================================================

-- CREATE TABLE order_items (
--     order_id VARCHAR(50),
--     order_item_id INT,
--     product_id VARCHAR(50),
--     seller_id VARCHAR(50),
--     shipping_limit_date DATETIME,
--     price DECIMAL(10,2),
--     freight_value DECIMAL(10,2)
-- );

-- LOAD DATA LOCAL INFILE
-- 'C:/Users/ashut/Desktop/Projects/end-to-end-e-commerce analytics project/Dataset/Raw_dataset/order_items_dataset.csv'
-- INTO TABLE order_items
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

-- =========================================================
-- ORDER_PAYMENTS TABLE
-- =========================================================

-- CREATE TABLE order_payments (
--     order_id VARCHAR(50),
--     payment_sequential INT,
--     payment_type VARCHAR(50),
--     payment_installments INT,
--     payment_value DECIMAL(10,2)
-- );

-- LOAD DATA LOCAL INFILE
-- 'C:/Users/ashut/Desktop/Projects/end-to-end-e-commerce analytics project/Dataset/Raw_dataset/order_payments_dataset.csv'
-- INTO TABLE order_payments
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

-- =========================================================
-- ORDER_REVIEWS TABLE
-- =========================================================

-- CREATE TABLE order_reviews (
--     review_id VARCHAR(50),
--     order_id VARCHAR(50),
--     review_score INT,
--     review_comment_title VARCHAR(50),
--     review_comment_message VARCHAR(1000),
--     review_creation_date DATETIME,
--     review_answer_timestamp DATETIME
-- );

-- LOAD DATA LOCAL INFILE
-- 'C:/Users/ashut/Desktop/Projects/end-to-end-e-commerce analytics project/Dataset/Raw_dataset/order_reviews_dataset.csv'
-- INTO TABLE order_reviews
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

-- =========================================================
-- ORDERS TABLE
-- =========================================================

-- CREATE TABLE orders (
--     order_id VARCHAR(50),
--     customer_id VARCHAR(50),
--     order_status VARCHAR(50),
--     order_purchase_timestamp DATETIME,
--     order_approved_at DATETIME,
--     order_delivered_carrier_date DATETIME,
--     order_delivered_customer_date DATETIME,
--     order_estimated_delivery_date DATETIME
-- );

-- LOAD DATA LOCAL INFILE
-- 'C:/Users/ashut/Desktop/Projects/end-to-end-e-commerce analytics project/Dataset/Raw_dataset/orders_dataset.csv'
-- INTO TABLE orders
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

-- =========================================================
-- PRODUCTS TABLE
-- =========================================================

-- CREATE TABLE products (
--     product_id VARCHAR(50),
--     product_category_name VARCHAR(100),
--     product_name_lenght INT,
--     product_description_lenght INT,
--     product_photos_qty INT,
--     product_weight_g INT,
--     product_length_cm INT,
--     product_height_cm INT,
--     product_width_cm INT
-- );

-- LOAD DATA LOCAL INFILE
-- 'C:/Users/ashut/Desktop/Projects/end-to-end-e-commerce analytics project/Dataset/Raw_dataset/products_dataset.csv'
-- INTO TABLE products
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

-- =========================================================
-- SELLERS TABLE
-- =========================================================

-- CREATE TABLE sellers (
--     seller_id VARCHAR(50),
--     seller_zip_code_prefix INT,
--     seller_city VARCHAR(50),
--     seller_state VARCHAR(50)
-- );

-- LOAD DATA LOCAL INFILE
-- 'C:/Users/ashut/Desktop/Projects/end-to-end-e-commerce analytics project/Dataset/Raw_dataset/sellers_dataset.csv'
-- INTO TABLE sellers
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

-- =========================================================
-- PRODUCT CATEGORY TRANSLATION TABLE
-- =========================================================

-- CREATE TABLE product_category_name_translation (
--     product_category_name VARCHAR(50),
--     product_category_name_english VARCHAR(50)
-- );

-- LOAD DATA LOCAL INFILE
-- 'C:/Users/ashut/Desktop/Projects/end-to-end-e-commerce analytics project/Dataset/Raw_dataset/product_category_name_translation.csv'
-- INTO TABLE product_category_name_translation
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

-- =========================================================
-- VERIFY DATA
-- =========================================================

-- SELECT * FROM customers LIMIT 10;
-- SELECT * FROM geolocation LIMIT 10;
-- SELECT * FROM order_items LIMIT 10;
-- SELECT * FROM order_payments LIMIT 10;
-- SELECT * FROM order_reviews LIMIT 10;
-- SELECT * FROM orders LIMIT 10;
-- SELECT * FROM products LIMIT 10;
-- SELECT * FROM sellers LIMIT 10;
-- SELECT * FROM product_category_name_translation LIMIT 10;