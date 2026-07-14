SELECT * FROM order_items;
-- SELECT 
--     SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS order_id_nulls,
--     SUM(CASE WHEN order_item_id IS NULL THEN 1 ELSE 0 END) AS item_id_nulls,
--     SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS product_id_nulls,
--     SUM(CASE WHEN seller_id IS NULL THEN 1 ELSE 0 END) AS seller_id_nulls,
--     SUM(CASE WHEN shipping_limit_date IS NULL THEN 1 ELSE 0 END) AS limit_date_nulls,
--     SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS price_nulls,
--     SUM(CASE WHEN freight_value IS NULL THEN 1 ELSE 0 END) AS freight_value_nulls
-- FROM order_items;  

-- SELECT 
-- 	order_id,	
--     order_item_id,	
--     product_id,	
--     seller_id,	
--     shipping_limit_date,	
--     price,
-- 	freight_value,
--     COUNT(*) AS duplicate_counts
-- FROM order_items
-- GROUP BY 
--     order_id,	
--     order_item_id,	
--     product_id,	
--     seller_id,	
--     shipping_limit_date,
--     price,
-- 	freight_value
-- HAVING COUNt(*) >=1
-- ORDER BY duplicate_counts DESC; 

-- TOP 10 HIGHEST SALES

-- SELECT order_id, SUM(price) AS highest_sales
-- FROM order_items	
-- GROUP BY order_id
-- ORDER BY highest_sales DESC
-- LIMIT 10;

-- TOP 10 SELLERS WITH HIGHEST REVENUE

-- SELECT seller_id, SUM(price) AS revenue
-- FROM order_items
-- GROUP BY seller_id
-- ORDER BY revenue DESC
-- LIMIT 10;

-- TOP 10 PRODUCT ORDERED

-- SELECT 
-- 	product_id, 
--     COUNT(order_item_id) AS order_count
-- FROM order_items
-- GROUP BY product_id
-- ORDER BY order_count DESC
-- LIMIT 10;

-- PRODUCT ORDERED ONLY ONE TIME

-- SELECT 
--     product_id, 
--     COUNT(order_item_id) AS order_item_id_counts,
-- FROM order_items
-- GROUP BY product_id
-- HAVING COUNT(order_item_id) = 1
-- ORDER BY order_count ASC;

-- TOP 10 PRODUCTS WITH MAX FREIGHT VALUE

-- SELECT 
--     DISTINCT seller_id,
-- 	product_id,
--     freight_value AS shipping_cost
-- FROM order_items
-- ORDER BY shipping_cost DESC
-- LIMIT 10;
-- 	
-- 	

