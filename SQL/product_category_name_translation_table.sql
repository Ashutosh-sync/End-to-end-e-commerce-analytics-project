SELECT * FROM product_category_name_translation;

-- DUPLICATE CHECK

-- SELECT product_category_name,
--        product_category_name_english,
--      COUNT(*) AS duplicate_count
-- FROM product_category_name_translation
-- GROUP BY product_category_name,
--          product_category_name_english
-- HAVING COUNT(*) >1;

-- NULL CHECK 

-- SELECT SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) AS name_nulls,
--        SUM(CASE WHEN product_category_name_english IS NULL THEN 1 ELSE 0 END) AS english_name_nulls
-- FROM product_category_name_translation
-- GROUP BY product_category_name,
--          product_category_name_english;

-- SELECT 
--     COUNT(*) AS category_count
-- FROM product_category_name_translation;

