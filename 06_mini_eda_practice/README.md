# 06 - Pre-Project EDA, SQLite & Statistics Practice (Apr 2026)

This folder bridges my Q1 tool foundations (Python, NumPy, Pandas, Matplotlib/Seaborn, SQL) into end-to-end exploratory workflows right before starting my **Customer Churn & Retention Analysis** project in May 2026.

## Key Concepts Covered
- **Python + SQLite Integration:** Creating local SQLite databases, running parameterized SQL queries, and pulling query outputs directly into Pandas via `pd.read_sql_query()`.
- **Descriptive Statistics & Outlier Bounds:** Comparing mean vs. median on skewed metrics, calculating IQR fences, and profiling subgroup distributions.
- **Hypothesis Testing (`scipy.stats`):** Using two-sample t-tests (`ttest_ind`) for numeric differences and Chi-Square tests (`chi2_contingency`) for categorical churn drivers ($p < 0.05$).
- **Cohort & Retention Analysis:** Grouping subscribers by signup month cohorts, tracking active retention over subsequent months, and plotting a retention heatmap.
- **Practice Mini-EDA:** End-to-end multi-table SQLite extraction + statistical validation + Seaborn visualization on a simulated telecom churn dataset.

## Notebook Index
1. `01_python_sqlite_integration.ipynb`
2. `02_descriptive_stats_and_distributions.ipynb`
3. `03_hypothesis_testing_ab_and_chi2.ipynb`
4. `04_cohort_and_retention_basics.ipynb`
5. `05_practice_telecom_churn_mini_eda.ipynb`
