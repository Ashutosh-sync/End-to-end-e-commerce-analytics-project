-- CHECK FOR NULL VALUES

-- SELECT
--    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS customer_id_nulls,
--    SUM(CASE WHEN customer_unique_id IS NULL THEN 1 ELSE 0 END) AS customer_unique_id_nulls,
--    SUM(CASE WHEN customer_zip_code_prefix IS NULL THEN 1 ELSE 0 END) AS customer_zip_code_prefix_nulls,
--    SUM(CASE WHEN customer_city IS NULL THEN 1 ELSE 0 END) AS customer_city_nulls,
--    SUM(CASE WHEN customer_state IS NULL THEN 1 ELSE 0 END) AS customer_city_nulls
-- FROM customers;

-- CHECK FOR DUPLICATES

-- SELECT 
--     customer_id,
-- 	customer_unique_id,
-- 	customer_zip_code_prefix,	
--     customer_city,	
--     customer_state,
--     COUNT(*) AS duplicate_count
-- FROM customers
-- GROUP BY     
--    customer_id,
--    customer_unique_id,
--    customer_zip_code_prefix,	
--    customer_city,	
--    customer_state
--    HAVING COUNT(*) >= 1;

-- CHECK FOR DUPLICATE CUSTOMER UNIQUE ID
-- NOTE:Repeated customers placing multiple orders

-- SELECT
--     customer_unique_id,
--     COUNT(*) AS order_count
-- FROM customers
-- GROUP BY customer_unique_id
-- HAVING COUNT(*) >= 1
-- ORDER BY order_count DESC;

-- CHECK FOR INVALID STATE CODE
-- Braxil has 27 unique state codes

-- SELECT DISTINCT(customer_state)
-- FROM customers
-- WHERE customer_state NOT IN (
--     'AC','AL','AP','AM','BA','CE','DF','ES','GO',
--     'MA','MT','MS','MG','PA','PB','PR','PE','PI',
--     'RJ','RN','RS','RO','RR','SC','SP','SE','TO'
-- );

-- STANDERDIZE CITY NAME

-- UPDATE customers
-- SET customer_city = CONCAT(
-- 	LOWER(LEFT(customer_city,1)),
--     LOWER(SUBSTRING(customer_city,2))
-- );    

-- VIEW 

-- CREATE VIEW vw_customers_clean AS 
-- SELECT
--     customer_id,
--     customer_unique_id,
--     LPAD(customer_zip_code_prefix, 5, '0') AS customer_zip_code_prefix,
--     customer_city,
--     customer_state
-- FROM customers; 

-- SELECT *
-- FROM vw_customers_clean;

-- TOP 10 CITIES BY CUSTOMER COUNT

-- SELECT 
-- 	customer_city, 
--     COUNT(customer_unique_id) AS customer_count
-- FROM customers
-- GROUP BY customer_city
-- ORDER BY customer_count DESC 
-- LIMIT 10;

-- CUSTOMER DISTRIBUTION BY STATE
-- SELECT 
-- 	customer_state,
-- 	COUNT(customer_unique_id) AS customer_count
-- FROM customers
-- GROUP BY customer_state ORDER BY customer_count DESC;

-- NUMBER OF UNIQUE CUSTOMERS

-- SELECT 
--     COUNT(DISTINCT customer_unique_id) AS unique_customers
-- FROM customers;    
    
    
    
    



   
    
    
    
