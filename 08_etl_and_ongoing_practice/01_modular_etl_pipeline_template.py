# Topic: Modular Python-to-SQL ETL Pipeline Template
# Dec 2026 - Ongoing Practice Notes
# Why this matters: Separating Extract, Transform, Validate, and Load into clean
# functions with structured logging makes retail/transaction pipelines easy to
# audit, re-run, and debug when upstream CSV exports change.

import io
import logging
import pandas as pd
from sqlalchemy import create_engine, text

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s | %(levelname)s | %(message)s",
    datefmt="%Y-%m-%d %H:%M:%S",
)

RAW_RETAIL_CSV = """invoice_id,branch,category,unit_price,quantity,payment_method,tx_date
INV-001,WALM001,Fashion Accessories,450.0,2,Credit Card,2026-11-02
INV-002,WALM001,Home & Lifestyle,320.0,3,UPI,2026-11-02
INV-001,WALM001,Fashion Accessories,450.0,2,Credit Card,2026-11-02
INV-003,WALM045,Electronics,1200.0,1,,2026-11-03
INV-004,WALM012,Fashion Accessories,,2,Cash,2026-11-03
INV-005,WALM045,Home & Lifestyle,540.0,2,Credit Card,2026-11-04
"""


def extract_data(csv_buffer):
    df = pd.read_csv(csv_buffer)
    logging.info(f"Extracted {len(df)} raw rows.")
    return df


def transform_data(df):
    initial_rows = len(df)

    # 1. Drop exact duplicate invoices
    df = df.drop_duplicates(subset=["invoice_id"], keep="first").copy()
    dups_removed = initial_rows - len(df)

    # 2. Drop rows missing critical numeric fields
    before_null_drop = len(df)
    df = df.dropna(subset=["unit_price", "quantity"]).copy()
    nulls_removed = before_null_drop - len(df)

    # 3. Standardize categorical fields and engineer line revenue
    df["payment_method"] = df["payment_method"].fillna("Unknown").str.strip()
    df["tx_date"] = pd.to_datetime(df["tx_date"])
    df["revenue"] = (df["unit_price"] * df["quantity"]).round(2)

    logging.info(
        f"Transform complete -> Removed {dups_removed} duplicates, "
        f"{nulls_removed} null rows | Clean rows: {len(df)}"
    )
    return df


def load_to_db(df, engine, table_name="clean_retail_txns"):
    rows = df.to_sql(table_name, con=engine, if_exists="replace", index=False)
    logging.info(f"Loaded {rows} validated rows into '{table_name}'.")


if __name__ == "__main__":
    # Use postgresql+psycopg2://user:pass@localhost:5432/db in local Postgres
    db_engine = create_engine("sqlite:///:memory:")

    raw_df = extract_data(io.StringIO(RAW_RETAIL_CSV))
    clean_df = transform_data(raw_df)
    load_to_db(clean_df, db_engine)

    with db_engine.connect() as conn:
        check = pd.read_sql(
            text("SELECT branch, COUNT(*) AS txns, SUM(revenue) AS total_rev FROM clean_retail_txns GROUP BY branch"),
            conn,
        )
    print("\nDatabase Verification Query:")
    print(check)
