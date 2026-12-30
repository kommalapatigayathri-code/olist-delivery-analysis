SELECT 'orders' AS table_name, COUNT(*) FROM orders
UNION ALL SELECT 'customers', COUNT(*) FROM customers
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'order_reviews', COUNT(*) FROM order_reviews;

select * from orders;
select * from customers;
select * from order_items;
select * from order_reviews;
select * from orders limit 10;
select * from customers limit 10;
select * from order_items limit 10;
select * from order_reviews limit 10;

-- finding dupicated records in all tables--

SELECT order_id, COUNT(*) FROM orders
GROUP BY order_id HAVING COUNT(*) > 1;
-- no duplicates in orders tables--

SELECT customer_id, COUNT(*) FROM customers
GROUP BY customer_id HAVING COUNT(*) > 1;
--no duplicates in customers tables--

SELECT order_id, order_item_id, COUNT(*) FROM order_items
GROUP BY order_id, order_item_id HAVING COUNT(*) > 1;
-- no duplicates in order_items tables--

SELECT order_id, COUNT(*) FROM order_reviews
GROUP BY order_id HAVING COUNT(*) > 1 
-- ORDER_REVIEWS: 547 orders have more than one review; average the score per order--

--finding missing values in entire tables-- 

SELECT
  COUNT(*) - COUNT(order_id) AS order_id,
  COUNT(*) - COUNT(customer_id) AS customer_id,
  COUNT(*) - COUNT(order_status) AS order_status,
  COUNT(*) - COUNT(order_purchase_timestamp) AS purchased,
  COUNT(*) - COUNT(order_approved_at) AS approved,
  COUNT(*) - COUNT(order_delivered_carrier_date) AS to_courier,
  COUNT(*) - COUNT(order_delivered_customer_date) AS delivered,
  COUNT(*) - COUNT(order_estimated_delivery_date) AS estimated
FROM orders

-- one row affect in orders tables--

SELECT
  COUNT(*) - COUNT(customer_id) AS customer_id,
  COUNT(*) - COUNT(customer_unique_id) AS unique_id,
  COUNT(*) - COUNT(customer_city) AS city,
  COUNT(*) - COUNT(customer_state) AS state
FROM customers;
-- one row affect  in customer tables --

SELECT
  COUNT(*) - COUNT(order_id) AS order_id,
  COUNT(*) - COUNT(order_item_id) AS order_item_id,
  COUNT(*) - COUNT(product_id) AS product_id,
  COUNT(*) - COUNT(seller_id) AS seller_id,
  COUNT(*) - COUNT(shipping_limit_date) AS shipping_limit,
  COUNT(*) - COUNT(price) AS price,
  COUNT(*) - COUNT(freight_value) AS freight_value
FROM order_items;
--one row affected in order items tables --

SELECT
  COUNT(*) - COUNT(review_id) AS review_id,
  COUNT(*) - COUNT(order_id) AS order_id,
  COUNT(*) - COUNT(review_score) AS review_score,
  COUNT(*) - COUNT(review_comment_title) AS comment_title,
  COUNT(*) - COUNT(review_comment_message) AS comment_message,
  COUNT(*) - COUNT(review_creation_date) AS creation_date,
  COUNT(*) - COUNT(review_answer_timestamp) AS answer_date
FROM order_reviews;

ALTER TABLE order_reviews
RENAME COLUMN review_comment_tittle TO review_comment_title;

SELECT column_name
FROM information_schema.columns
WHERE table_name = 'order_reviews'
ORDER BY ordinal_position;
-- order_reviews: most missing values are in comment title and message--



--- showing the resulet before and after for orders tables--

SELECT
  COUNT(*) AS original_orders,
  COUNT(*) FILTER (
    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
  ) AS clean_orders
FROM orders;

--showing the result before and after for order_reviews tables--
SELECT
  COUNT(*) AS original_reviews,
  COUNT(DISTINCT order_id) AS unique_orders
FROM order_reviews;
---showing the result before and after for the customers tables --
SELECT
  COUNT(*) AS original_customers,
  COUNT(DISTINCT customer_id) AS clean_customers
FROM customers;

---showing the result before and after for orders_items  tables--

SELECT
  COUNT(*) AS original_items,
  COUNT(DISTINCT (order_id, order_item_id)) AS clean_items
FROM order_items;

-- customers and order_items: no duplicates, all rows kept--

