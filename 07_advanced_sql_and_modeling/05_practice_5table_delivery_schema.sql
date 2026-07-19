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
