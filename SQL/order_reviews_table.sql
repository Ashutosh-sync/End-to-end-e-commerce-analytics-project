-- SELECT * FROM order_reviews;

-- NULL CHECK
-- SELECT
--    SUM(CASE WHEN review_id IS NULL THEN 1 ELSE 0 END) AS review_id_nulls,
--    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS order_id_nulls,
--    SUM(CASE WHEN review_score IS NULL THEN 1 ELSE 0 END) AS review_score_nulls,
--    SUM(CASE WHEN review_comment_title IS NULL THEN 1 ELSE 0 END) AS comment_title_nulls,
--    SUM(CASE WHEN review_comment_message IS NULL THEN 1 ELSE 0 END) AS comment_message_nulls,
--    SUM(CASE WHEN review_creation_date IS NULL THEN 1 ELSE 0 END) AS creation_date_nulls,
--    SUM(CASE WHEN review_answer_timestamp IS NULL THEN 1 ELSE 0 END) AS answer_timestamp
-- FROM order_reviews;

-- REVIEWS BY ORDER'S COUNT

-- SELECT COUNT(order_id) AS order_id_count, review_score
-- FROM order_reviews
-- GROUP BY review_score
-- ORDER BY review_score;

