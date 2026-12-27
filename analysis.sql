-- Tables
CREATE TABLE orders (
    order_id text PRIMARY KEY,
    customer_id text,
    order_status text,
    order_purchase_timestamp timestamp,
    order_approved_at timestamp,
    order_delivered_carrier_date timestamp,
    order_delivered_customer_date timestamp,
    order_estimated_delivery_date timestamp
);

CREATE TABLE customers (
    customer_id text PRIMARY KEY,
    customer_unique_id text,
    customer_zip_code_prefix text,
    customer_city text,
    customer_state text
);

-- 1. Late percentage by purchase month
SELECT to_char(order_purchase_timestamp, 'YYYY-MM') AS month,
       COUNT(*) AS delivered_orders,
       ROUND(AVG((order_delivered_customer_date::date
                  > order_estimated_delivery_date::date)::int) * 100, 1) AS late_pct
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
GROUP BY month
ORDER BY month;

-- 2. Late percentage by state
SELECT c.customer_state,
       COUNT(*) AS delivered_orders,
       ROUND(AVG((o.order_delivered_customer_date::date
                  > o.order_estimated_delivery_date::date)::int) * 100, 1) AS late_pct
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY late_pct DESC;

-- 3. Rio de Janeiro: late percentage and delivery stages by month
SELECT to_char(o.order_purchase_timestamp, 'YYYY-MM') AS month,
       COUNT(*) AS delivered_orders,
       ROUND(AVG((o.order_delivered_customer_date::date
                  > o.order_estimated_delivery_date::date)::int) * 100, 1) AS late_pct,
       ROUND(AVG(EXTRACT(EPOCH FROM o.order_delivered_carrier_date
                 - o.order_purchase_timestamp) / 86400), 1) AS days_to_carrier,
       ROUND(AVG(EXTRACT(EPOCH FROM o.order_delivered_customer_date
                 - o.order_delivered_carrier_date) / 86400), 1) AS days_in_transit
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND c.customer_state = 'RJ'
  AND o.order_purchase_timestamp >= '2017-10-01'
  AND o.order_purchase_timestamp < '2018-07-01'
GROUP BY month
ORDER BY month;
