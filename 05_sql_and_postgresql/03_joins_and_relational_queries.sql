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
    (104, 3, '2026-03-06', 690.00);

INSERT INTO deliveries VALUES
    (901, 101, 24),
    (902, 102, 31),
    (903, 103, 45);
    -- Note: order 104 is not yet delivered, user 4 (Meera) has 0 orders

-- 1. Multi-table LEFT JOIN across users, orders, and deliveries
SELECT
    u.user_id,
    u.user_name,
    u.city,
    COUNT(o.order_id)              AS total_orders,
    COALESCE(SUM(o.bill_amt), 0)   AS total_spend,
    ROUND(AVG(d.mins_taken), 1)    AS avg_delivery_mins
FROM users u
LEFT JOIN food_orders o ON u.user_id = o.user_id
LEFT JOIN deliveries d  ON o.order_id = d.order_id
GROUP BY u.user_id, u.user_name, u.city
ORDER BY total_spend DESC;

-- 2. Anti-Join: Find registered users who have NEVER placed an order
SELECT u.user_id, u.user_name, u.city
FROM users u
LEFT JOIN food_orders o ON u.user_id = o.user_id
WHERE o.order_id IS NULL;
