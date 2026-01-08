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
with open(csv_path, mode="w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(f, fieldnames=["branch", "category", "revenue"])
    writer.writeheader()
    writer.writerows(sales_rows)

# Read back and aggregate revenue by branch
branch_totals = {}
with open(csv_path, mode="r", encoding="utf-8") as f:
    reader = csv.DictReader(f)
    for row in reader:
        branch = row["branch"]
        rev = float(row["revenue"])
        branch_totals[branch] = branch_totals.get(branch, 0.0) + rev

print("Branch Totals from CSV:", branch_totals)


# ---------------------------------------------------------
# 2. Exporting & Parsing Structured JSON
# ---------------------------------------------------------
summary_payload = {
    "report_month": "2026-01",
