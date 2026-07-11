-- Topic: Filling Missing Calendar Dates with generate_series()
-- Jul 2026 - Practice Notes
-- Why this matters: If a branch had 0 orders on Tuesday, GROUP BY sale_date simply
-- skips Tuesday—which breaks rolling averages and time-series line charts.
-- Generating a continuous calendar spine and LEFT JOINing fixes this cleanly.

DROP TABLE IF EXISTS sparse_orders;

CREATE TABLE sparse_orders (
    order_date DATE,
    amount     NUMERIC(8, 2)
);

-- Notice 2026-07-03 and 2026-07-05 have zero orders
INSERT INTO sparse_orders VALUES
    ('2026-07-01', 1200),
    ('2026-07-01',  800),
    ('2026-07-02', 1500),
    ('2026-07-04', 2100),
    ('2026-07-06', 1750);

WITH calendar_spine AS (
    SELECT generate_series(
        DATE '2026-07-01',
        DATE '2026-07-06',
        INTERVAL '1 day'
    )::DATE AS cal_date
),
daily_agg AS (
    SELECT
        order_date,
        COUNT(*)    AS order_cnt,
        SUM(amount) AS daily_rev
    FROM sparse_orders
    GROUP BY order_date
)
SELECT
    c.cal_date,
    COALESCE(d.order_cnt, 0) AS orders,
    COALESCE(d.daily_rev, 0) AS revenue
FROM calendar_spine c
LEFT JOIN daily_agg d ON c.cal_date = d.order_date
ORDER BY c.cal_date;
