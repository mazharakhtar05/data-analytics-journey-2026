-- Topic: Rolling Window Frames (ROWS BETWEEN) & NTILE Segmentation
-- Jul 2026 - Practice Notes
-- Why this matters: Daily revenue fluctuates wildly between weekdays and weekends.
-- A 3-day or 7-day moving average smooths daily spikes, while NTILE(4) splits
-- customers into spend quartiles without hardcoded thresholds.

DROP TABLE IF EXISTS daily_store_sales;

CREATE TABLE daily_store_sales (
    sale_date DATE PRIMARY KEY,
    revenue   NUMERIC(10, 2) NOT NULL
);

INSERT INTO daily_store_sales VALUES
    ('2026-07-01', 22000),
    ('2026-07-02', 24500),
    ('2026-07-03', 21000),
    ('2026-07-04', 34000),
    ('2026-07-05', 38500),
    ('2026-07-06', 25000),
    ('2026-07-07', 26200);

-- 1. 3-Day Moving Average & Cumulative Month-to-Date Revenue
SELECT
    sale_date,
