-- PRODUCT CATEGORY THAT GENERATES THE HIGHEST REVENUE

-- SELECT
--     product_category_name_translation.product_category_name_english AS category,
--     COUNT(DISTINCT orders.order_id) AS total_order,
--     SUM(order_items.price) AS revenue,
--     ROUND(AVG(order_items.price), 2) AS avg_price
-- FROM orders
-- JOIN order_items
--     ON orders.order_id = order_items.order_id
-- JOIN products
--     ON order_items.product_id = products.product_id
-- LEFT JOIN product_category_name_translation
--     ON products.product_category_name = product_category_name_translation.product_category_name
-- WHERE orders.order_status = 'delivered'
-- GROUP BY product_category_name_translation.product_category_name_english
-- ORDER BY revenue DESC;

-- STATES THAT GENERATE THE HIGHEST REVENUE

-- SELECT
--     customers.customer_state AS state,
--     SUM(order_items.price) AS revenue
-- FROM customers
-- JOIN orders
--     ON customers.customer_id = orders.customer_id
-- JOIN order_items
--     ON orders.order_id = order_items.order_id
-- WHERE orders.order_status = 'delivered'
-- GROUP BY customers.customer_state
-- ORDER BY revenue DESC
-- LIMIT 10;

-- SELLERS THAT GENERATE THE HIGHEST SALES

-- SELECT
--     order_items.seller_id,
--     SUM(order_items.price) AS sales
-- FROM orders
-- JOIN order_items
--     ON orders.order_id = order_items.order_id
-- WHERE orders.order_status = 'delivered'
-- GROUP BY order_items.seller_id
-- ORDER BY sales DESC;

-- SELLERS WHO RECEIVE THE HIGHEST CUSTOMER RATINGS

-- SELECT
--     sellers.seller_id,
--     AVG(order_reviews.review_score) AS avg_customer_rating
-- FROM sellers
-- JOIN order_items
--     ON sellers.seller_id = order_items.seller_id
-- JOIN order_reviews
--     ON order_reviews.order_id = order_items.order_id
-- GROUP BY sellers.seller_id
-- ORDER BY avg_customer_rating DESC;

-- DOES DELIVERY DELAY AFFECT CUSTOMER RATINGS?

-- SELECT
--     orders.order_id,
--     orders.order_status,
--     order_reviews.review_score,
--     DATEDIFF(
--         orders.order_delivered_customer_date,
--         orders.order_estimated_delivery_date
--     ) AS delayed_time
-- FROM orders
-- JOIN order_reviews
--     ON orders.order_id = order_reviews.order_id
-- WHERE orders.order_status = 'delivered'
-- ORDER BY delayed_time DESC;

-- PRODUCT CATEGORIES WITH THE MOST LATE DELIVERIES

-- SELECT
--     products.product_category_name AS product,
--     product_category_name_translation.product_category_name_english AS english_name,
--     SUM(
--         CASE
--             WHEN orders.order_delivered_customer_date >
--                  orders.order_estimated_delivery_date
--             THEN 1
--             ELSE 0
--         END
--     ) AS late_deliveries
-- FROM orders
-- JOIN order_items
--     ON orders.order_id = order_items.order_id
-- JOIN products
--     ON order_items.product_id = products.product_id
-- JOIN product_category_name_translation
--     ON product_category_name_translation.product_category_name =
--        products.product_category_name
-- GROUP BY
--     products.product_category_name,
--     product_category_name_translation.product_category_name_english
-- ORDER BY late_deliveries DESC;

-- MOST POPULAR PAYMENT METHODS

-- SELECT
--     order_payments.payment_type,
--     COUNT(*) AS total_order
-- FROM orders
-- JOIN order_payments
--     ON orders.order_id = order_payments.order_id
-- GROUP BY order_payments.payment_type
-- ORDER BY total_order DESC;

-- DO CUSTOMERS USING INSTALLMENTS SPEND MORE?

-- SELECT
--     order_payments.payment_installments AS installments,
--     ROUND(AVG(order_payments.payment_value), 2) AS avg_order_value
-- FROM order_payments
-- JOIN order_items
--     ON order_payments.order_id = order_items.order_id
-- GROUP BY order_payments.payment_installments
-- ORDER BY installments;

-- CUSTOMER STATES WITH THE HIGHEST AVERAGE ORDER VALUE

-- SELECT
--     customer_state,
--     AVG(total_order_value) AS avg_order_value
-- FROM (
--     SELECT
--         orders.order_id,
--         customers.customer_state,
--         SUM(order_items.price) AS total_order_value
--     FROM customers
--     JOIN orders
--         ON customers.customer_id = orders.customer_id
--     JOIN order_items
--         ON order_items.order_id = orders.order_id
--     GROUP BY
--         orders.order_id,
--         customers.customer_state
-- ) AS t
-- GROUP BY customer_state;

-- PRODUCT CATEGORIES WITH THE HIGHEST REVIEW SCORES

-- SELECT
--     products.product_category_name AS product,
--     ROUND(AVG(order_reviews.review_score), 2) AS review
-- FROM products
-- JOIN order_items
--     ON products.product_id = order_items.product_id
-- JOIN order_reviews
--     ON order_reviews.order_id = order_items.order_id
-- GROUP BY products.product_category_name
-- ORDER BY review DESC;

-- MONTHLY SALES TREND

-- SELECT
--     DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS month,
--     MONTHNAME(order_purchase_timestamp) AS month_name,
--     SUM(price) AS revenue
-- FROM orders
-- JOIN order_items
--     ON orders.order_id = order_items.order_id
-- WHERE orders.order_status = 'delivered'
-- GROUP BY
--     DATE_FORMAT(order_purchase_timestamp, '%Y-%m'),
--     MONTHNAME(order_purchase_timestamp)
-- ORDER BY month;

-- WHICH MONTH HAS THE MOST DELAYED DELIVERIES?

-- SELECT
--     MONTH(order_purchase_timestamp) AS month_number,
--     MONTHNAME(order_purchase_timestamp) AS month,
--     SUM(
--         CASE
--             WHEN order_delivered_customer_date >
--                  order_estimated_delivery_date
--             THEN 1
--             ELSE 0
--         END
--     ) AS late_deliveries
-- FROM orders
-- GROUP BY
--     MONTH(order_purchase_timestamp),
--     MONTHNAME(order_purchase_timestamp)
-- ORDER BY month_number;

-- SELLERS WITH HIGH REVENUE BUT POOR RATINGS

-- SELECT
--     sellers.seller_id,
--     SUM(order_items.price) AS revenue,
--     ROUND(AVG(order_reviews.review_score), 1) AS rating
-- FROM sellers
-- JOIN order_items
--     ON sellers.seller_id = order_items.seller_id
-- JOIN order_reviews
--     ON order_reviews.order_id = order_items.order_id
-- GROUP BY sellers.seller_id
-- ORDER BY revenue DESC, rating ASC;

-- PRODUCT CATEGORIES THAT ARE EXPENSIVE TO SHIP

-- SELECT
--     products.product_category_name,
--     product_category_name_translation.product_category_name_english AS english_name,
--     SUM(order_items.freight_value) AS shipping_cost
-- FROM product_category_name_translation
-- JOIN products
--     ON product_category_name_translation.product_category_name =
--        products.product_category_name
-- JOIN order_items
--     ON order_items.product_id = products.product_id
-- GROUP BY
--     products.product_category_name,
--     product_category_name_translation.product_category_name_english
-- ORDER BY shipping_cost DESC;

-- STATES WITH HIGH REVENUE AND LOW CUSTOMER SATISFACTION

-- SELECT
--     customers.customer_state,
--     SUM(order_items.price) AS revenue,
--     ROUND(AVG(order_reviews.review_score), 2) AS satisfaction
-- FROM customers
-- JOIN orders
--     ON customers.customer_id = orders.customer_id
-- JOIN order_reviews
--     ON order_reviews.order_id = orders.order_id
-- JOIN order_items
--     ON order_items.order_id = orders.order_id
-- GROUP BY customers.customer_state
-- ORDER BY revenue DESC, satisfaction ASC;