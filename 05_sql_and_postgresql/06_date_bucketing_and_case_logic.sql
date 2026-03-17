-- Topic: CASE Expressions, EXTRACT & 2-Hour Demand Window Bucketing
-- Mar 2026 - Practice Notes
-- Why this matters: Operational teams need to know exact peak hours (e.g., lunch
-- vs dinner rush) and segment transactions by basket size or payment behavior.

DROP TABLE IF EXISTS app_orders;

CREATE TABLE app_orders (
    order_id   INT PRIMARY KEY,
    order_ts   TIMESTAMP NOT NULL,
    order_amt  NUMERIC(8, 2) NOT NULL
);

INSERT INTO app_orders VALUES
    (1, '2026-03-10 09:15:00',  240.00),
    (2, '2026-03-10 12:35:00',  680.00),
    (3, '2026-03-10 13:50:00',  920.00),
    (4, '2026-03-10 16:10:00',  310.00),
    (5, '2026-03-10 20:05:00', 1150.00),
    (6, '2026-03-10 21:40:00',  840.00);

-- Bucket timestamps into 2-hour demand windows and classify basket tiers
SELECT
    FLOOR(EXTRACT(HOUR FROM order_ts) / 2) * 2        AS window_start_hr,
    (FLOOR(EXTRACT(HOUR FROM order_ts) / 2) * 2) + 2  AS window_end_hr,
    COUNT(*)                                          AS order_count,
    SUM(order_amt)                                    AS window_revenue,
    SUM(CASE WHEN order_amt >= 750 THEN 1 ELSE 0 END) AS high_value_orders
FROM app_orders
GROUP BY 1, 2
ORDER BY window_start_hr;
