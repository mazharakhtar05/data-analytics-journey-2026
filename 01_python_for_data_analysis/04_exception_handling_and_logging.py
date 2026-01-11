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
        price = float(row["unit_price"])

        if qty <= 0:
            raise ValueError(f"Quantity must be positive, got {qty}")

    except KeyError as e:
        logging.warning(f"Skipping row due to missing column: {e}")
        return None
    except (ValueError, TypeError) as e:
        logging.warning(f"Row {row.get('id')} rejected -> {e}")
        return None
    else:
        # Runs only if no exception occurred
        return {
            "id": tx_id,
            "qty": qty,
            "unit_price": price,
            "total": round(qty * price, 2),
        }


clean_records = []
for record in raw_transactions:
    parsed = parse_transaction(record)
    if parsed is not None:
        clean_records.append(parsed)

logging.info(f"Finished processing: {len(clean_records)}/{len(raw_transactions)} valid rows.")
print("Clean Output:", clean_records)
