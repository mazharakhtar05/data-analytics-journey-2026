# Topic: Automated Pre-Load Data Quality Assertions
# Dec 2026 - Ongoing Practice Notes
# Why this matters: Catching negative quantities, unexpected nulls, or duplicate
# primary keys before loading into PostgreSQL prevents silent KPI corruption.

import pandas as pd


class DataQualityError(Exception):
    pass


def run_quality_checks(df, required_cols, unique_key):
    """Runs schema, uniqueness, null, and range checks on a cleaned DataFrame."""
    # 1. Schema check
    missing_cols = set(required_cols) - set(df.columns)
    if missing_cols:
        raise DataQualityError(f"Missing required columns: {missing_cols}")

    # 2. Non-empty check
    if df.empty:
        raise DataQualityError("DataFrame is empty after cleaning.")

    # 3. Primary key uniqueness
    dup_count = df[unique_key].duplicated().sum()
    if dup_count > 0:
        raise DataQualityError(f"Found {dup_count} duplicate keys in '{unique_key}'.")

    # 4. Null check on critical columns
    null_counts = df[required_cols].isna().sum()
    cols_with_nulls = null_counts[null_counts > 0].to_dict()
    if cols_with_nulls:
        raise DataQualityError(f"Unexpected nulls found: {cols_with_nulls}")

    # 5. Business range rules
    if (df["revenue"] <= 0).any():
        raise DataQualityError("Detected zero or negative revenue rows.")

    print(f"[PASS] All data quality checks passed for {len(df)} records.")
    return True


if __name__ == "__main__":
    sample_clean = pd.DataFrame({
        "invoice_id": ["INV-001", "INV-002", "INV-003"],
        "branch": ["WALM001", "WALM001", "WALM045"],
        "revenue": [900.0, 960.0, 1200.0],
    })

    run_quality_checks(
        sample_clean,
        required_cols=["invoice_id", "branch", "revenue"],
        unique_key="invoice_id",
    )
