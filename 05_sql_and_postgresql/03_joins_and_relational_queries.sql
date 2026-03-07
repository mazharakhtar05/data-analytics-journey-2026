-- Topic: Multi-Table Joins & Anti-Joins (PostgreSQL)
-- Mar 2026 - Practice Notes
-- Why this matters: Business metrics rarely sit in one table. INNER JOIN keeps
-- matching records, while LEFT JOIN + WHERE right.id IS NULL surfaces inactive
-- users or unfulfilled orders.

DROP TABLE IF EXISTS deliveries;
DROP TABLE IF EXISTS food_orders;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id   INT PRIMARY KEY,
    user_name VARCHAR(60),
    city      VARCHAR(40)
);

CREATE TABLE food_orders (
    order_id   INT PRIMARY KEY,
    user_id    INT REFERENCES users(user_id),
    order_date DATE,
    bill_amt   NUMERIC(8, 2)
);

CREATE TABLE deliveries (
    delivery_id INT PRIMARY KEY,
    order_id    INT REFERENCES food_orders(order_id),
    mins_taken  INT
);

INSERT INTO users VALUES
    (1, 'Aarav', 'Kanpur'),
    (2, 'Sneha', 'Lucknow'),
    (3, 'Kabir', 'Kanpur'),
    (4, 'Meera', 'Varanasi');

INSERT INTO food_orders VALUES
    (101, 1, '2026-03-01', 540.00),
    (102, 1, '2026-03-04', 820.00),
    (103, 2, '2026-03-03', 410.00),
