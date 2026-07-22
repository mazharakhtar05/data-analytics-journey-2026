-- Topic: Practice Mini-Script - 5-Table Food Delivery Relational Analytics
-- Jul 2026 - Practice Notes
-- Goal: Practice a normalized 5-table schema (customers, restaurants, orders,
-- riders, deliveries) with PK/FK constraints, repeat-buyer HAVING filters,
-- DENSE_RANK() restaurant leaderboards, and delivery bottleneck detection.

DROP TABLE IF EXISTS deliv_deliveries CASCADE;
DROP TABLE IF EXISTS deliv_orders CASCADE;
DROP TABLE IF EXISTS deliv_riders CASCADE;
DROP TABLE IF EXISTS deliv_restaurants CASCADE;
DROP TABLE IF EXISTS deliv_customers CASCADE;

CREATE TABLE deliv_customers (
    customer_id INT PRIMARY KEY,
    full_name   VARCHAR(60) NOT NULL,
    city        VARCHAR(40) NOT NULL
);

CREATE TABLE deliv_restaurants (
    restaurant_id INT PRIMARY KEY,
    name          VARCHAR(60) NOT NULL,
    city          VARCHAR(40) NOT NULL
);

CREATE TABLE deliv_riders (
    rider_id   INT PRIMARY KEY,
    rider_name VARCHAR(60) NOT NULL,
    zone       VARCHAR(40) NOT NULL
);

CREATE TABLE deliv_orders (
    order_id      INT PRIMARY KEY,
    customer_id   INT REFERENCES deliv_customers(customer_id),
    restaurant_id INT REFERENCES deliv_restaurants(restaurant_id),
    order_ts      TIMESTAMP NOT NULL,
    total_amount  NUMERIC(8, 2) NOT NULL
);

CREATE TABLE deliv_deliveries (
    delivery_id   INT PRIMARY KEY,
    order_id      INT UNIQUE REFERENCES deliv_orders(order_id),
    rider_id      INT REFERENCES deliv_riders(rider_id),
    delivery_mins INT NOT NULL
);

INSERT INTO deliv_customers VALUES
    (1, 'Aman Verma',  'Kanpur'),
    (2, 'Priya Nair',  'Kanpur'),
    (3, 'Rohan Singh', 'Lucknow');

INSERT INTO deliv_restaurants VALUES
    (10, 'Kanpur Spice',   'Kanpur'),
    (20, 'Nawab Kitchen',  'Kanpur'),
    (30, 'Gomti Tandoor',  'Lucknow');

INSERT INTO deliv_riders VALUES
    (100, 'Vikram', 'North'),
    (200, 'Deepak', 'Central');

INSERT INTO deliv_orders VALUES
    (1001, 1, 10, '2026-07-10 13:15:00', 450.00),
    (1002, 1, 20, '2026-07-12 20:30:00', 680.00),
    (1003, 1, 10, '2026-07-15 21:10:00', 520.00),
    (1004, 2, 20, '2026-07-14 14:05:00', 790.00),
    (1005, 3, 30, '2026-07-16 20:45:00', 910.00);

INSERT INTO deliv_deliveries VALUES
    (501, 1001, 100, 26),
    (502, 1002, 200, 48),
    (503, 1003, 100, 29),
    (504, 1004, 200, 52),
    (505, 1005, 100, 31);

-- 1. Segment high-value repeat buyers (> 2 orders AND > 1,000 lifetime spend)
SELECT
    c.full_name,
    c.city,
    COUNT(o.order_id) AS order_count,
    SUM(o.total_amount) AS lifetime_spend
FROM deliv_customers c
JOIN deliv_orders o ON c.customer_id = o.customer_id
GROUP BY c.full_name, c.city
HAVING COUNT(o.order_id) > 2
   AND SUM(o.total_amount) > 1000;

-- 2. Rank restaurants within each city & check average rider delivery SLA
WITH rest_perf AS (
    SELECT
        r.city,
        r.name AS restaurant_name,
        COUNT(o.order_id)             AS orders,
        SUM(o.total_amount)           AS revenue,
        ROUND(AVG(d.delivery_mins), 1) AS avg_delivery_mins
    FROM deliv_restaurants r
    JOIN deliv_orders o     ON r.restaurant_id = o.restaurant_id
    JOIN deliv_deliveries d ON o.order_id = d.order_id
    GROUP BY r.city, r.name
)
SELECT
    city,
    DENSE_RANK() OVER (PARTITION BY city ORDER BY revenue DESC) AS city_rank,
    restaurant_name,
    orders,
    revenue,
    avg_delivery_mins
FROM rest_perf;
