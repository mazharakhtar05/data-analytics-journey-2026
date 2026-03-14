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
WITH jan_sales AS (
    SELECT city, restaurant_name, monthly_revenue
    FROM restaurant_orders
    WHERE order_month = '2026-01-01'
)
SELECT
    city,
    restaurant_name,
    monthly_revenue,
    ROW_NUMBER() OVER (PARTITION BY city ORDER BY monthly_revenue DESC) AS row_num,
    RANK()       OVER (PARTITION BY city ORDER BY monthly_revenue DESC) AS rnk,
    DENSE_RANK() OVER (PARTITION BY city ORDER BY monthly_revenue DESC) AS dense_rnk
FROM jan_sales;

-- 2. Month-over-Month growth and cumulative revenue for Spice Hub using LAG & SUM OVER
SELECT
    restaurant_name,
    order_month,
    monthly_revenue,
    LAG(monthly_revenue) OVER (PARTITION BY restaurant_name ORDER BY order_month) AS prev_month_rev,
    SUM(monthly_revenue) OVER (PARTITION BY restaurant_name ORDER BY order_month) AS running_total_rev
FROM restaurant_orders
WHERE restaurant_name = 'Spice Hub'
ORDER BY order_month;
