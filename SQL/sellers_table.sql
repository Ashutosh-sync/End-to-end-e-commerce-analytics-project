-- SELECT * FROM sellers;

-- NULLL CHECK
-- SELECT 
--     SUM(CASE WHEN seller_zip_code_prefix IS NULL THEN 1 ELSE 0 END),
--     SUM(CASE WHEN seller_city IS NULL THEN 1 ELSE 0 END),
--     SUM(CASE WHEN seller_state IS NULL THEN 1 ELSE 0 END)
-- FROM sellers
-- ORDER BY seller_id ASC;

-- TOTAL SELLERS

-- SELECT COUNT(seller_id)
-- FROM sellers;

-- NUMBER OF DISTICT CITIS

-- SELECT COUNT(DISTINCT seller_city) AS city_count
-- FROM sellers;

-- NUMBER OF UNIQUE STATE

-- SELECT COUNT(DISTINCT seller_state) AS state_count
-- FROM sellers;

-- NUMBER OF SELLERS IN EACH STATE

-- SELECT seller_state, COUNT(seller_id) AS total_seller
-- FROM sellers
-- GROUP BY seller_state
-- ORDER BY total_seller DESC;

-- STATE HAS MOST SELLERS

-- SELECT seller_state, COUNT(seller_id) AS total_seller
-- FROM sellers
-- GROUP BY seller_state
-- ORDER BY total_seller DESC
-- LIMIT 1;

--  CITY HAS MOST SELLERS

-- SELECT seller_city, COUNT(seller_id) AS total_seller
-- FROM sellers
-- GROUP BY seller_city
-- ORDER BY total_seller DESC;

-- MOST SELLER BY ZIP CODE PREFIX

-- SELECT seller_zip_code_prefix, COUNT(seller_id) AS total_seller
-- FROM sellers
-- GROUP BY seller_zip_code_prefix
-- ORDER BY total_seller DESC
-- LIMIT 10;

-- DUPLICATE CHECK FOR SELLER ID

-- SELECT seller_id, COUNT(*) AS duplicate_count
-- FROM sellers
-- GROUP BY seller_id
-- HAVING COUNT(*) >1;

-- MISSING VALUE check 

-- SELECT
-- COUNT(*) - COUNT(seller_city) AS missing_city,
-- COUNT(*) - COUNT(seller_state) AS missing_state,
-- COUNT(*) - COUNT(seller_zip_code_prefix) AS missing_zip
-- FROM sellers;

-- SELLERS IN EACH CITY AND STATE

-- SELECT seller_city, seller_state, COUNT(seller_id) AS total_seller
-- FROM sellers
-- GROUP BY seller_city, seller_state
-- ORDER BY total_seller DESC;

-- CITY HAVE MORE THAN 10 SELLERS

-- SELECT seller_city,
--        COUNT(*) AS total_sellers
-- FROM sellers
-- GROUP BY seller_city
-- HAVING COUNT(*) > 10
-- ORDER BY total_sellers DESC;





