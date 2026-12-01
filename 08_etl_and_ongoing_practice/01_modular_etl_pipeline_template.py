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
