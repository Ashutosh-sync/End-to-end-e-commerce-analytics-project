SELECT * FROM products;

-- PRODUCT COUNT

-- SELECT COUNT(*)
-- FROM products;

--  -- UNIQUE PRODUCTS CATEGORY
--  
-- SELECT COUNT(DISTINCT product_category_name)  AS unique_products
-- FROM products;

-- PRODUCT COUNT BY CATEGORY

-- SELECT product_category_name, 
-- 	   COUNT(*) AS product_count
-- FROM products
-- GROUP BY  product_category_name
-- ORDER BY product_count DESC;

-- HIGHEST WEIGHT PRODUCTS IN KG

-- SELECT product_category_name,
--        ROUND((product_weight_g/1000),2) AS weight_kg
-- FROM products
-- ORDER BY product_weight_g DESC
-- LIMIT 10;

-- AVERAGE PRODUCT_WEIGHT IN KG

-- SELECT 
-- 	AVG(ROUND((product_weight_g/1000),2)) AS avg_weight_kg
-- FROM products;

-- ALTER TABLE products
-- RENAME COLUMN product_name_lenght TO product_name_length;

-- ALTER TABLE products
-- RENAME COLUMN product_description_lenght TO product_description_length;

-- AVERAGE PRODUCT SIZE

-- SELECT ROUND(AVG(product_length_cm),2) AS avg_len,
-- 	   ROUND(AVG(product_height_cm),2) AS avg_ht,
-- 	   ROUND(AVG(product_width_cm),2) AS avg_width
-- FROM products;

-- PRODUCT WITH MOST PHOTOS

-- SELECT product_id,
--        product_photos_qty
-- FROM products
-- ORDER BY product_photos_qty DESC;    

-- WHICH CATEGORIES HAVE THE HAVIEST PRODUCTS ON AVEARGE

-- SELECT product_category_name,
--        ROUND(AVG(product_weight_g/1000),2) AS avg_weight_kg
-- FROM products
-- GROUP BY product_category_name
-- ORDER BY avg_weight_kg DESC;

-- LARGEST PRODUCT BY VOLUME

-- SELECT product_id,
--     product_length_cm*product_height_cm*product_width_cm AS volume
-- FROM products
-- ORDER BY volume DESC
-- LIMIT 10;  

-- WHICH CATEGORY HAS THE HIGHEST AVERAGE VOLUME



-- SELECT product_category_name,
--     ROUND(AVG(product_length_cm*product_height_cm*product_width_cm),2) AS avg_volume
-- FROM products
-- GROUP BY product_category_name
-- ORDER BY avg_volume DESC;

-- MISSING VALUE COUNT

-- SELECT
-- COUNT(*) - COUNT(product_category_name) AS missing_category,
-- COUNT(*) - COUNT(product_weight_g) AS missing_weight,
-- COUNT(*) - COUNT(product_length_cm) AS missing_length,
-- COUNT(*) - COUNT(product_width_cm) AS missing_width,
-- COUNT(*) - COUNT(product_height_cm) AS missing_height
-- FROM products;

-- CATEGORIES HAVE LONGEST PRODUCT NAMES

-- SELECT product_category_name,
--        ROUND(AVG(product_name_length),2) AS name_length
-- FROM products
-- GROUP BY product_category_name
-- ORDER BY name_length DESC;

-- CATEGORIES HAVE LONGEST PRODUCT DESCRIPTION

-- SELECT product_category_name,
--        ROUND(AVG(product_description_length),2) AS description_length
-- FROM products
-- GROUP BY product_category_name
-- ORDER BY description_length DESC;









   
 



    

