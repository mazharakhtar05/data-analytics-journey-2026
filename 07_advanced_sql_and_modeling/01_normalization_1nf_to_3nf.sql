-- Topic: Database Normalization (1NF -> 2NF -> 3NF) in PostgreSQL
-- Jul 2026 - Practice Notes
-- Why this matters: Storing customer city, restaurant cuisine, and order items
-- in one flat table causes update anomalies and wasted storage. Splitting into
-- 3NF entity tables keeps every fact stored in exactly one place.

-- BEFORE (Unnormalized flat export):
-- raw_dump(order_id, cust_name, cust_city, rest_name, rest_city, item_name, item_price, qty)

DROP TABLE IF EXISTS norm_order_items CASCADE;
DROP TABLE IF EXISTS norm_orders CASCADE;
DROP TABLE IF EXISTS norm_restaurants CASCADE;
DROP TABLE IF EXISTS norm_customers CASCADE;

-- 3NF Entity Tables (no transitive or partial dependencies)
CREATE TABLE norm_customers (
    cust_id   SERIAL PRIMARY KEY,
    cust_name VARCHAR(80) NOT NULL,
    cust_city VARCHAR(50) NOT NULL
);

CREATE TABLE norm_restaurants (
    rest_id   SERIAL PRIMARY KEY,
    rest_name VARCHAR(80) NOT NULL,
    rest_city VARCHAR(50) NOT NULL,
    cuisine   VARCHAR(40) NOT NULL
);

CREATE TABLE norm_orders (
    order_id   SERIAL PRIMARY KEY,
    cust_id    INT       NOT NULL REFERENCES norm_customers(cust_id),
    rest_id    INT       NOT NULL REFERENCES norm_restaurants(rest_id),
    order_ts   TIMESTAMP NOT NULL
);

CREATE TABLE norm_order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id      INT           NOT NULL REFERENCES norm_orders(order_id) ON DELETE CASCADE,
    item_name     VARCHAR(80)   NOT NULL,
    unit_price    NUMERIC(8, 2) NOT NULL CHECK (unit_price >= 0),
    quantity      INT           NOT NULL CHECK (quantity > 0)
);

-- Seed sample 3NF records
INSERT INTO norm_customers (cust_name, cust_city) VALUES
    ('Aman Verma', 'Kanpur'),
    ('Priya Nair', 'Lucknow');

INSERT INTO norm_restaurants (rest_name, rest_city, cuisine) VALUES
    ('Awadh Biryani', 'Lucknow', 'Mughlai'),
    ('Tandoor Junction', 'Kanpur', 'North Indian');

INSERT INTO norm_orders (cust_id, rest_id, order_ts) VALUES
    (1, 2, '2026-07-04 13:15:00'),
    (2, 1, '2026-07-04 20:40:00');

INSERT INTO norm_order_items (order_id, item_name, unit_price, quantity) VALUES
    (1, 'Paneer Tikka', 260.00, 2),
    (1, 'Garlic Naan',   55.00, 4),
    (2, 'Mutton Biryani', 420.00, 1);

-- Reconstruct full order invoice cleanly via normalized joins
SELECT
    o.order_id,
    c.cust_name,
    r.rest_name,
    SUM(oi.unit_price * oi.quantity) AS order_total
FROM norm_orders o
JOIN norm_customers c    ON o.cust_id = c.cust_id
JOIN norm_restaurants r  ON o.rest_id = r.rest_id
JOIN norm_order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, c.cust_name, r.rest_name;
