# 07 - Advanced SQL, Normalization & Python-DB Bridge (Jul 2026)

This folder covers database normalization (1NF to 3NF), rolling window frames, calendar gap-filling with `generate_series()`, and connecting Python/Pandas to SQL databases via `SQLAlchemy`—preparing directly for my **Zomato Food Delivery Relational SQL Analysis** (Aug–Sep 2026) and **Walmart ETL Pipeline** (Oct–Nov 2026).

## Key Concepts Covered
- **Normalization (1NF → 2NF → 3NF):** Eliminating repeating groups, partial dependencies, and transitive dependencies by splitting flat tables into clean entity schemas.
- **Rolling Window Frames & Quartiles:** Computing 7-day moving averages (`ROWS BETWEEN 6 PRECEDING AND CURRENT ROW`), `FIRST_VALUE()`, and `NTILE(4)` customer spend tiers.
- **Date Series & Gap Filling:** Using PostgreSQL `generate_series()` with a `LEFT JOIN` so zero-order dates still appear in time-series reports.
- **Python + SQLAlchemy Bridge:** Creating engines (`create_engine`), pushing cleaned DataFrames to SQL tables (`.to_sql()`), and running parameterized queries (`pd.read_sql()`).
- **Practice Mini-Schema:** Architecting a 5-table delivery schema (`customers`, `restaurants`, `orders`, `riders`, `deliveries`) and solving repeat-buyer (`HAVING`), `DENSE_RANK()`, and peak demand queries.

## File Guide
1. `01_normalization_1nf_to_3nf.sql`
2. `02_rolling_windows_and_frames.sql`
3. `03_recursive_ctes_and_date_series.sql`
4. `04_python_sqlalchemy_postgres_bridge.ipynb`
5. `05_practice_5table_delivery_schema.sql`
