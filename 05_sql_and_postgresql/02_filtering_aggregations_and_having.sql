-- Topic: Filtering Rows (WHERE) vs Filtering Groups (HAVING)
-- Mar 2026 - Practice Notes
-- Why this matters: WHERE filters raw rows before aggregation; HAVING filters
-- aggregated groups after GROUP BY (e.g., finding repeat buyers with > 2 orders).

DROP TABLE IF EXISTS retail_txns;

CREATE TABLE retail_txns (
    txn_id       VARCHAR(10) PRIMARY KEY,
    customer_id  VARCHAR(10) NOT NULL,
    branch       VARCHAR(30) NOT NULL,
    category     VARCHAR(30) NOT NULL,
    payment_mode VARCHAR(20),
    amount       NUMERIC(10, 2) NOT NULL
);

INSERT INTO retail_txns VALUES
    ('T01', 'C01', 'Kanpur_A',  'Fashion',     'Credit Card', 1200.00),
    ('T02', 'C01', 'Kanpur_A',  'Home',        'UPI',          850.00),
    ('T03', 'C01', 'Kanpur_B',  'Fashion',     'Credit Card', 1500.00),
    ('T04', 'C02', 'Lucknow_A', 'Electronics', NULL,          4200.00),
    ('T05', 'C02', 'Lucknow_A', 'Fashion',     'Cash',         650.00),
    ('T06', 'C03', 'Kanpur_A',  'Home',        'UPI',          920.00),
    ('T07', 'C04', 'Lucknow_B', 'Electronics', 'Credit Card', 5100.00),
    ('T08', 'C04', 'Lucknow_B', 'Home',        'Credit Card', 1300.00);

-- 1. Branch & category revenue summary with NULL payment fallback
SELECT
    branch,
    COALESCE(payment_mode, 'Not Recorded') AS payment_method,
    COUNT(txn_id)                          AS total_txns,
    COUNT(DISTINCT customer_id)            AS unique_customers,
    SUM(amount)                            AS total_revenue,
    ROUND(AVG(amount), 2)                  AS avg_basket
FROM retail_txns
GROUP BY branch, COALESCE(payment_mode, 'Not Recorded')
ORDER BY total_revenue DESC;

-- 2. Segment high-value repeat buyers (2+ orders AND > 2,500 total spend)
SELECT
    customer_id,
    COUNT(*)    AS order_count,
    SUM(amount) AS lifetime_spend
FROM retail_txns
GROUP BY customer_id
HAVING COUNT(*) >= 2
   AND SUM(amount) > 2500
ORDER BY lifetime_spend DESC;
