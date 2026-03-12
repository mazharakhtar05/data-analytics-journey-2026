-- Topic: Window Functions (RANK, DENSE_RANK, Running Totals & LAG)
-- Mar 2026 - Practice Notes
-- Why this matters: Unlike GROUP BY, window functions keep individual rows intact
-- while computing rankings within partitions, cumulative sums, or previous-row deltas.

DROP TABLE IF EXISTS restaurant_orders;

CREATE TABLE restaurant_orders (
    city            VARCHAR(30),
    restaurant_name VARCHAR(50),
    order_month     DATE,
    monthly_revenue NUMERIC(10, 2)
);

INSERT INTO restaurant_orders VALUES
    ('Kanpur',  'Spice Hub',      '2026-01-01', 120000),
    ('Kanpur',  'Spice Hub',      '2026-02-01', 138000),
    ('Kanpur',  'Spice Hub',      '2026-03-01', 152000),
    ('Kanpur',  'Tandoor Express','2026-01-01', 138000),
    ('Kanpur',  'Biryani House',  '2026-01-01',  95000),
    ('Lucknow', 'Awadh Kitchen',  '2026-01-01', 180000),
    ('Lucknow', 'Kebab Corner',   '2026-01-01', 165000);

-- 1. Rank restaurants within each city for Jan 2026 (handling ties cleanly with DENSE_RANK)
