-- Topic: Common Table Expressions (CTEs) & Subqueries
-- Mar 2026 - Practice Notes
-- Why this matters: Chaining CTEs (WITH step1 AS ..., step2 AS ...) breaks
-- multi-stage logic into readable blocks instead of deeply nested subqueries.

DROP TABLE IF EXISTS branch_monthly_sales;

CREATE TABLE branch_monthly_sales (
    branch_id  VARCHAR(15),
    sale_year  INT,
    sale_month INT,
    revenue    NUMERIC(10, 2)
);

INSERT INTO branch_monthly_sales VALUES
    ('WALM001', 2025, 3, 85000),
    ('WALM001', 2026, 3, 94500),
    ('WALM012', 2025, 3, 72000),
    ('WALM012', 2026, 3, 61200),
    ('WALM045', 2025, 3, 98000),
    ('WALM045', 2026, 3, 36630);

-- Multi-CTE pipeline to compute Year-over-Year (YoY) branch revenue change
WITH rev_2025 AS (
    SELECT branch_id, revenue AS prev_rev
    FROM branch_monthly_sales
    WHERE sale_year = 2025 AND sale_month = 3
),
rev_2026 AS (
    SELECT branch_id, revenue AS curr_rev
    FROM branch_monthly_sales
    WHERE sale_year = 2026 AND sale_month = 3
)
SELECT
    c.branch_id,
    p.prev_rev                                                        AS rev_2025,
    c.curr_rev                                                        AS rev_2026,
    ROUND(((c.curr_rev - p.prev_rev) / p.prev_rev) * 100, 2)          AS yoy_change_pct
FROM rev_2026 c
JOIN rev_2025 p ON c.branch_id = p.branch_id
ORDER BY yoy_change_pct ASC;
