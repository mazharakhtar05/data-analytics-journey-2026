# 05 - SQL & PostgreSQL for Data Analysis (Mar 2026)

This folder covers relational schema design and analytical querying in PostgreSQL—building the exact SQL patterns used in my Zomato Food Delivery and Walmart Retail Sales projects.

## SQL Query Execution Order (Mental Model)
1. `FROM` / `JOIN` — Assemble the base table set
2. `WHERE` — Filter individual rows before grouping
3. `GROUP BY` — Collapse rows into buckets
4. `HAVING` — Filter grouped buckets (e.g., `COUNT(*) > 5`)
5. `SELECT` — Compute expressions and window functions
6. `DISTINCT` — Remove duplicate output rows
7. `ORDER BY` — Sort final result set
8. `LIMIT` / `OFFSET` — Slice top-N rows

## File Guide
1. `01_schema_design_and_constraints.sql` — Normalized tables, `PRIMARY KEY`, `FOREIGN KEY`, `CHECK`, `UNIQUE`, and indexes.
2. `02_filtering_aggregations_and_having.sql` — `WHERE` vs `HAVING`, `COUNT(DISTINCT)`, `COALESCE`, and segment filtering.
3. `03_joins_and_relational_queries.sql` — `INNER JOIN`, `LEFT JOIN` anti-joins, multi-table joins, and avoiding row fan-out.
4. `04_ctes_and_subqueries.sql` — Modular `WITH` CTE pipelines, `EXISTS`/`IN`, and period-over-period comparisons.
5. `05_window_functions_ranking_running.sql` — `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`, running totals, and `LAG()`/`LEAD()`.
6. `06_date_bucketing_and_case_logic.sql` — `CASE WHEN` tiers, `EXTRACT()`, 2-hour demand windows, and rolling date filters.
7. `07_practice_delivery_analytics.sql` — End-to-end PostgreSQL practice script combining schema setup, CTEs, `DENSE_RANK()`, and peak demand bucketing.
