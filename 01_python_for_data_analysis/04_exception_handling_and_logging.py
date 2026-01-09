# Topic: Exception Handling & Basic Pipeline Logging
# Jan 2026 - Practice Notes
# Why this matters: Real datasets always have a few broken rows (text in a numeric
# column, missing keys, bad dates). Catching errors per row lets the pipeline
# finish while logging exactly which rows were skipped.

import logging

# Configure simple console logging with timestamps
logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s | %(levelname)s | %(message)s",
    datefmt="%H:%M:%S",
)

raw_transactions = [
    {"id": 1, "qty": "4", "unit_price": "250.0"},
    {"id": 2, "qty": "two", "unit_price": "499.0"},     # bad qty string
    {"id": 3, "qty": "3", "unit_price": None},        # missing price
    {"id": 4, "qty": "0", "unit_price": "1200.0"},    # zero qty edge case
    {"id": 5, "qty": "2", "unit_price": "850.5"},
]


def parse_transaction(row):
    """Validates and computes line total for a single raw transaction dict."""
    try:
        tx_id = row["id"]
        qty = int(row["qty"])
