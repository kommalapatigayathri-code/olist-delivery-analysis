-- View: one average review score per order
CREATE OR REPLACE VIEW order_score AS
SELECT order_id, AVG(review_score) AS score
FROM order_reviews
GROUP BY order_id;

-- View: label each delivered order as Late or On time
CREATE OR REPLACE VIEW delivery_label AS
SELECT order_id,
  CASE WHEN order_delivered_customer_date::date
          > order_estimated_delivery_date::date
       THEN 'Late' ELSE 'On time' END AS delivery_status
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;

-- Q1: What percentage of delivered orders arrived late?
-- Finding: 6,534 of 96,470 (6.77%)
SELECT COUNT(*) AS delivered_orders,
       COUNT(*) FILTER (WHERE delivery_status = 'Late') AS late_orders,
       ROUND(100.0 * COUNT(*) FILTER (WHERE delivery_status = 'Late')
             / COUNT(*), 2) AS late_percentage
FROM delivery_label;

-- Q2: Do late orders get lower ratings?
-- Finding: Late 2.27, On time 4.29
SELECT d.delivery_status, ROUND(AVG(s.score), 2) AS average_rating
FROM delivery_label d
JOIN order_score s ON d.order_id = s.order_id
GROUP BY d.delivery_status;

-- Q3: Which states have the highest late percentage?
-- Finding: AL 21.41%; RJ 12.11% with high volume
SELECT c.customer_state, COUNT(*) AS delivered_orders,
       ROUND(100.0 * COUNT(*) FILTER (WHERE d.delivery_status = 'Late')
             / COUNT(*), 2) AS late_percentage
FROM delivery_label d
JOIN orders o ON d.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY late_percentage DESC;

-- Q4: Which sellers (50+ orders) have the highest late percentage?
-- Finding: seller 06a2c3af has 19.02% across 389 orders
SELECT i.seller_id, COUNT(*) AS delivered_orders,
       ROUND(100.0 * COUNT(*) FILTER (WHERE d.delivery_status = 'Late')
             / COUNT(*), 2) AS late_percentage
FROM delivery_label d
JOIN (SELECT DISTINCT order_id, seller_id FROM order_items) i
  ON d.order_id = i.order_id
GROUP BY i.seller_id
HAVING COUNT(*) >= 50
ORDER BY late_percentage DESC
LIMIT 10;

-- Q5: Which months had the highest late percentage (500+ orders)?
-- Finding: 2018-03 18.96%, 2018-02 14.13%, 2017-11 12.40%
SELECT TO_CHAR(o.order_purchase_timestamp, 'YYYY-MM') AS month,
       COUNT(*) AS delivered_orders,
       ROUND(100.0 * COUNT(*) FILTER (WHERE d.delivery_status = 'Late')
             / COUNT(*), 2) AS late_percentage
FROM delivery_label d
JOIN orders o ON d.order_id = o.order_id
GROUP BY month
HAVING COUNT(*) >= 500
ORDER BY late_percentage DESC
LIMIT 5;
