-- Topic: Relational Schema Design, Constraints & Indexes (PostgreSQL)
-- Mar 2026 - Practice Notes
-- Why this matters: Clean primary/foreign keys and CHECK constraints prevent
-- orphan orders, negative prices, and duplicate records at the database layer.

DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id   SERIAL PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(120) UNIQUE NOT NULL,
    city          VARCHAR(60)  DEFAULT 'Kanpur',
    plan_tier     VARCHAR(20)  NOT NULL CHECK (plan_tier IN ('Basic', 'Standard', 'Premium')),
    signup_date   DATE         NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE orders (
    order_id      SERIAL PRIMARY KEY,
    customer_id   INT            NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_ts      TIMESTAMP      NOT NULL DEFAULT NOW(),
    status        VARCHAR(20)    NOT NULL CHECK (status IN ('COMPLETED', 'CANCELLED', 'REFUNDED')),
    total_amount  NUMERIC(10, 2) NOT NULL CHECK (total_amount >= 0)
);

-- Index foreign keys and frequent filter columns to speed up joins & date scans
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_order_ts    ON orders(order_ts);

INSERT INTO customers (full_name, email, city, plan_tier, signup_date) VALUES
    ('Aman Verma',   'aman@example.com',   'Kanpur',   'Premium', '2025-10-12'),
    ('Priya Sharma', 'priya@example.com',  'Lucknow',  'Basic',   '2025-11-04'),
    ('Rohan Singh',  'rohan@example.com',  'Varanasi', 'Basic',   '2026-01-15');

INSERT INTO orders (customer_id, order_ts, status, total_amount) VALUES
    (1, '2026-03-01 13:20:00', 'COMPLETED', 1450.00),
    (1, '2026-03-04 19:45:00', 'COMPLETED', 2200.00),
    (2, '2026-03-02 14:10:00', 'COMPLETED',  780.00),
    (3, '2026-03-05 21:05:00', 'CANCELLED',  950.00);

SELECT * FROM orders;
