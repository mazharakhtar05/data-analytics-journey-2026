# Topic: Reading and Writing CSV & JSON Files Safely
# Jan 2026 - Practice Notes
# Why this matters: Before touching Pandas read_csv/read_json, it helps to know
# how Python's built-in csv and json modules stream files line-by-line (especially
# useful when a file is malformed or needs pre-cleaning).

import csv
import json
import os

TEMP_DIR = "sample_io_output"
os.makedirs(TEMP_DIR, exist_ok=True)

csv_path = os.path.join(TEMP_DIR, "branch_sales.csv")
json_path = os.path.join(TEMP_DIR, "branch_summary.json")

# ---------------------------------------------------------
# 1. Writing & Reading CSV using DictWriter / DictReader
# ---------------------------------------------------------
sales_rows = [
    {"branch": "Kanpur_Central", "category": "Electronics", "revenue": "45200"},
    {"branch": "Lucknow_Gomti", "category": "Clothing", "revenue": "28900"},
    {"branch": "Kanpur_South", "category": "Groceries", "revenue": "19450"},
    {"branch": "Lucknow_Gomti", "category": "Electronics", "revenue": "51000"},
]

# Always pass newline="" on Windows/cross-platform so blank lines aren't inserted
