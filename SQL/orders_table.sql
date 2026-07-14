SELECT * FROM orders;

-- DUPLICATE VALUE CHECK

-- SELECT
-- 	order_id,
-- 	customer_id,
-- 	order_status,
-- 	order_purchase_timestamp,
-- 	order_approved_at,
-- 	order_delivered_carrier_date,
-- 	order_delivered_customer_date,
-- 	order_estimated_delivery_date,
--     COUNT(*) AS count_duplicates
-- FROM orders
-- GROUP BY 
-- 	order_id,
-- 	customer_id,
-- 	order_status,
-- 	order_purchase_timestamp,
-- 	order_approved_at,
-- 	order_delivered_carrier_date,
-- 	order_delivered_customer_date,
-- 	order_estimated_delivery_date
-- HAVING COUNT(*)>1;   

-- SELECT *
-- FROM orders
-- WHERE order_delivered_carrier_date IS NULL;

-- DESCRIBE orders;
-- ORDER STATUS

-- SELECT order_status,
-- 	   COUNT(*) AS total_orders
-- FROM orders
-- GROUP BY order_status
-- ORDER BY total_orders DESC;

-- CANCELED ORDERS

-- SELECT order_status, 
-- 	   COUNT(order_id) AS order_count
-- FROM orders
-- GROUP BY order_status
-- HAVING order_status = 'canceled';

-- ORDER DELIVERED

-- SELECT order_status,
-- 	   COUNT(order_id) AS order_count
-- FROM orders
-- GROUP BY order_status
-- HAVING order_status = 'delivered';

-- ORDER PLACE IN EACH MONTH

-- SELECT COUNT(order_id) AS order_count, 
-- 	   MONTH(order_purchase_timestamp) AS month
-- FROM orders  
-- GROUP BY MONTH(order_purchase_timestamp)
-- ORDER BY month;

-- ORDER PLACE IN EACH WEEKDAY

-- SELECT COUNT(order_id) AS order_count, 
-- 	   WEEKDAY(order_purchase_timestamp) AS weekday
-- FROM orders
-- GROUP BY WEEKDAY(order_purchase_timestamp)
-- ORDER BY weekday;

-- NUMBER OF ORDER IN EACH HOUR

-- SELECT COUNT(order_id) AS order_count,
-- 	   HOUR(order_purchase_timestamp) AS hour
-- FROM orders
-- GROUP BY HOUR(order_purchase_timestamp)
-- ORDER BY hour DESC;

-- HOW MANY ORDERS WERE DELIVERED LATE

-- SELECT COUNT(*) AS delivered_late
-- FROM orders
-- WHERE order_estimated_delivery_date < order_delivered_customer_date;

-- DELIVERED ON TIME

-- SELECT COUNT(order_id) AS delivered_on_time
-- FROM orders
-- WHERE order_estimated_delivery_date >= order_delivered_customer_date;

-- LATE ORDER PERCENTAGE

-- SELECT ROUND(
-- 		  COUNT(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1 END)*100/COUNT(*),2
--           ) AS late_order_percentage
-- FROM orders
-- WHERE order_status = 'delivered';

-- MAXIMUM ORDER MONTHS

-- SELECT MONTHNAME(order_purchase_timestamp) AS month,
--        COUNT(order_id) AS order_count
-- FROM orders
-- GROUP BY MONTHNAME(order_purchase_timestamp)
-- ORDER BY order_count DESC;

-- DUPLICATE CHECK 

-- SELECT customer_id,
-- 	   order_status,
-- 	   order_purchase_timestamp,
-- 	   order_approved_at,	
--        order_delivered_carrier_date,	
-- 	   order_delivered_customer_date,	
--        order_estimated_delivery_date,
--     COUNT(*) AS duplicate_count
-- FROM orders
-- GROUP BY customer_id,
-- 	     order_status,
-- 	     order_purchase_timestamp,
-- 	     order_approved_at,	
--          order_delivered_carrier_date,	
--          order_delivered_customer_date,	
--          order_estimated_delivery_date
-- HAVING COUNT(*) <= 1;    

-- NULL CHECK 
--     
-- SELECT
-- 	SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS id_nulls,
--     SUM(CASE WHEN order_status IS NULL THEN 1 ELSE 0 END) AS status_nulls,
--     SUM(CASE WHEN order_purchase_timestamp IS NULL THEN 1 ELSE 0 END) AS purchase_timestamp_nulls,
--     SUM(CASE WHEN order_approved_at IS NULL THEN 1 ELSE 0 END) AS approved_at_nulls,
--     SUM(CASE WHEN order_delivered_carrier_date IS NULL THEN 1 ELSE 0 END) AS delivered_carrier_date_nulls,
--     SUM(CASE WHEN order_estimated_delivery_date IS NULL THEN 1 ELSE 0 END) AS estimated_delivery_date
-- FROM orders;   

-- TIME TAKEN IN DELIVERY

-- SELECT order_id, 
--        DATEDIFF(order_delivered_carrier_date, order_purchase_timestamp) AS delivery_days
-- FROM orders
-- WHERE order_status = 'delivered'
-- ORDER BY delivery_days DESC;

-- AVERAGE DELIVERY TIME BY ORDER STATUS

-- SELECT order_status, 
--        AVG(DATEDIFF(order_delivered_carrier_date, order_purchase_timestamp)) AS avg_days
-- FROM orders
-- GROUP BY order_status
-- ORDER BY avg_days DESC;
--   
-- ORDERS WERE PLACED EACH YEAR

-- SELECT YEAR(order_purchase_timestamp) AS year,
--        COUNT(order_id) AS order_count
-- FROM orders
-- GROUP BY YEAR(order_purchase_timestamp)
-- ORDER BY year;  

-- MONTH HAS HIGHEST CANCELATION RATE

-- SELECT MONTHNAME(order_purchase_timestamp) AS month, 
--        COUNT(*) AS canceled_order
-- FROM orders
-- WHERE order_status = 'canceled'
-- GROUP BY MONTHNAME(order_purchase_timestamp)
-- ORDER BY month;

-- AVERAGE DELIVERY TIME

-- SELECT
--     ROUND(AVG(DATEDIFF(order_delivered_carrier_date, order_purchase_timestamp)),2) AS avg_delivery_days
-- FROM orders
-- WHERE order_status = 'delivered';  

-- AVERAGE APPROVAL TIME
--        
-- SELECT
--     AVG(TIMESTAMPDIFF(HOUR,
--     order_purchase_timestamp,
--     order_approved_at)) AS avg_approval_hours
-- FROM orders;


    

                 
 
