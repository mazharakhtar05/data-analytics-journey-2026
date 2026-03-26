-- Topic: Practice Mini-Script - Food Delivery Operations & Retention SQL
-- Mar 2026 - Practice Notes
-- Goal: Combine relational joins, CTEs, DENSE_RANK(), HAVING segmentation,
-- and 2-hour demand bucketing into one clean PostgreSQL analytical script.

DROP TABLE IF EXISTS practice_orders CASCADE;
DROP TABLE IF EXISTS practice_restaurants CASCADE;
DROP TABLE IF EXISTS practice_customers CASCADE;

CREATE TABLE practice_customers (
    cust_id   INT PRIMARY KEY,
    cust_name VARCHAR(50),
    city      VARCHAR(30)
);

CREATE TABLE practice_restaurants (
    rest_id   INT PRIMARY KEY,
    rest_name VARCHAR(50),
    cuisine   VARCHAR(30)
);

CREATE TABLE practice_orders (
    order_id   INT PRIMARY KEY,
    cust_id    INT REFERENCES practice_customers(cust_id),
    rest_id    INT REFERENCES practice_restaurants(rest_id),
    order_ts   TIMESTAMP,
    amount     NUMERIC(8, 2),
    delivery_m INT
);

INSERT INTO practice_customers VALUES
    (1, 'Aman',  'Kanpur'),
    (2, 'Priya', 'Kanpur'),
    (3, 'Rohan', 'Lucknow'),
    (4, 'Neha',  'Lucknow');

INSERT INTO practice_restaurants VALUES
    (10, 'Royal Biryani',   'North Indian'),
    (20, 'Wok & Roll',      'Chinese'),
    (30, 'Pizza Craft',     'Italian');

INSERT INTO practice_orders VALUES
    (1001, 1, 10, '2026-03-15 13:10:00', 650, 26),
    (1002, 1, 10, '2026-03-18 20:25:00', 780, 32),
    (1003, 1, 20, '2026-03-22 21:05:00', 520, 29),
    (1004, 2, 30, '2026-03-16 13:45:00', 890, 41),
    (1005, 3, 10, '2026-03-19 20:50:00', 710, 28),
    (1006, 3, 30, '2026-03-25 14:15:00', 620, 35),
    (1007, 4, 20, '2026-03-27 21:30:00', 480, 24);

-- Query 1: Rank restaurants by total revenue & check average delivery SLA
WITH rest_metrics AS (
    SELECT
        r.rest_name,
        r.cuisine,
        COUNT(o.order_id)           AS total_orders,
        SUM(o.amount)               AS total_revenue,
        ROUND(AVG(o.delivery_m), 1) AS avg_delivery_mins
    FROM practice_restaurants r
    LEFT JOIN practice_orders o ON r.rest_id = o.rest_id
    GROUP BY r.rest_name, r.cuisine
)
SELECT
    DENSE_RANK() OVER (ORDER BY total_revenue DESC) AS revenue_rank,
    rest_name,
    cuisine,
    total_orders,
    total_revenue,
    avg_delivery_mins
FROM rest_metrics;

-- Query 2: High-value repeat customers (2+ orders AND > 1,200 total spend)
SELECT
    c.cust_name,
    c.city,
    COUNT(o.order_id) AS order_count,
    SUM(o.amount)     AS lifetime_spend
FROM practice_customers c
JOIN practice_orders o ON c.cust_id = o.cust_id
GROUP BY c.cust_name, c.city
HAVING COUNT(o.order_id) >= 2
   AND SUM(o.amount) > 1200
ORDER BY lifetime_spend DESC;

-- Query 3: 2-hour demand-window breakdown
SELECT
    FLOOR(EXTRACT(HOUR FROM order_ts) / 2) * 2 AS hour_bucket_start,
    COUNT(*)                                   AS orders_in_window,
    SUM(amount)                                AS revenue_in_window
FROM practice_orders
GROUP BY 1
ORDER BY orders_in_window DESC;
