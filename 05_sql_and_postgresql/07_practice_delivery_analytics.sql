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
