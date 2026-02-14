# 03 - Pandas Data Wrangling (Feb 2026)

This folder covers my core tabular data manipulation workflow in Pandas—moving from raw, messy CSV/JSON tables into clean, joined, and aggregated datasets ready for exploratory analysis.

## Key Concepts Covered
- **Series, DataFrames & I/O:** Building DataFrames from dicts/lists, inspecting schema and memory (`.info()`, `.describe()`, `.memory_usage()`), and reading/writing CSVs cleanly.
- **Indexing, Filtering & Sorting:** Explicit `.loc` vs. positional `.iloc`, multi-condition boolean masks, `.isin()`, `.between()`, `.query()`, and sorting records.
- **Missing Values & Duplicates:** Auditing nulls (`.isna().sum()`), group-level median/mode imputation, and deduplicating by business keys with `.drop_duplicates(subset=...)`.
- **String & Datetime Wrangling:** Vectorized `.str` cleaning (`.strip()`, `.title()`, regex `.extract()`), `pd.to_datetime()`, `.dt` features (month, day_name, hour), and calculating customer tenure.
- **GroupBy, Aggregations & Pivots:** Named aggregations (`.agg()`), `.transform()` for group shares/ratios, `pd.pivot_table()`, and `pd.crosstab()`.
- **Merging, Joining & Concatenating:** `pd.merge()` (`inner`, `left`, `outer`), catching accidental many-to-many row explosions using `validate=`, and stacking tables with `pd.concat()`.
- **Practice Mini-Notebook:** Consolidating three separate relational tables (customers, orders, and support tickets), resolving join fan-out duplicates, engineering customer KPIs, and flagging churn risk tiers.

## Notebook Index
1. `01_series_dataframes_and_io.ipynb`
2. `02_indexing_filtering_and_sorting.ipynb`
3. `03_missing_values_and_duplicates.ipynb`
4. `04_string_and_datetime_operations.ipynb`
5. `05_groupby_aggregations_and_pivots.ipynb`
6. `06_merging_joining_and_concat.ipynb`
7. `07_practice_ecommerce_data_cleaning.ipynb`
