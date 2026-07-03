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

