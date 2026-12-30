--what percentage of delivered orders arrived late?
SELECT
  COUNT(*) AS delivered_orders,
  COUNT(*) FILTER (
    WHERE order_delivered_customer_date::date
        > order_estimated_delivery_date::date
  ) AS late_orders
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;

--When did each delivered order arrive, when was it promised, and what rating did the customer give?--
  SELECT
  o.order_id,
  o.order_delivered_customer_date::date AS delivered,
  o.order_estimated_delivery_date::date AS promised,
  r.review_score
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
-- giving each ord
SELECT order_id, AVG(review_score) AS score
FROM order_reviews
GROUP BY order_id
LIMIT 10;
LIMIT 10;