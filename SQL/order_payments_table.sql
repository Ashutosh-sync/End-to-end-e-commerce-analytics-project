-- SELECT * FROM order_payments;
-- CHECK NULL VALUE

-- SELECT 
--     SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS order_id_nulls,
--     SUM(CASE WHEN payment_sequential IS NULL THEN 1 ELSE 0 END) AS payment_seqential_nulls,
--     SUM(CASE WHEN payment_type IS NULL THEN 1 ELSE 0 END) AS payment_type_nulls,
--     SUM(CASE WHEN payment_installments IS NULL THEN 1 ELSE 0 END) AS payment_installments_nulls,
--     SUM(CASE WHEN payment_value IS NULL THEN 1 ELSE 0 END) AS payment_value_nulls
-- FROM order_payments;  

-- DUPLICATE VALUE CHECK

-- SELECT 
--     order_id,
-- 	payment_sequential,	
--     payment_type,	
--     payment_installments,
-- 	payment_value,
--     COUNT(*) AS duplicate_counts
-- FROM order_payments
-- GROUP BY
-- 	order_id,
-- 	payment_sequential,	
--     payment_type,	
--     payment_installments,
-- 	payment_value
-- HAVING COUNT(*)>=1    
-- ORDER BY duplicate_counts;  

-- ORDERS WITH NO EMIS

-- SELECT 
--     order_id, 
-- 	payment_type, 
-- 	payment_installments, 
-- 	payment_value
-- FROM order_payments
-- WHERE payment_installments = 0;

-- MAX INSTALLEMNTS ORDERS

-- SELECT order_id,
--        payment_installments
-- FROM order_payments
-- ORDER BY payment_installments DESC;

-- PAYMENT TYPE BY ORDER ID COUNT

-- SELECT payment_type,
--        COUNT(order_id) AS order_id_count
-- FROM order_payments
-- GROUP BY payment_type;

-- ORDERS WHERE PAYMENT TYPE AND PAYMENT VALUE IS NOT DEFINED

-- SELECT *
-- FROM order_payments
-- WHERE payment_type = 'not_defined';

-- Returns the count of payment records for each payment_sequential value.

-- SELECT payment_sequential, 
--        COUNT(*) AS times_occured
-- FROM order_payments
-- GROUP BY payment_sequential
-- ORDER BY payment_sequential;

-- ORDERS WITH MULTIPLE PAYMENT RECORDS

-- SELECT order_id,
--        COUNT(*) AS payment_records
-- FROM order_payments
-- GROUP BY order_id
-- HAVING COUNT(*) > 1
-- ORDER BY payment_records;





--     
