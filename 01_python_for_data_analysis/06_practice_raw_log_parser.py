# Topic: Practice Mini-Script - End-to-End Raw Order Log Parser
# Jan 2026 - Practice Notes
# Goal: Combine file/text parsing, deduplication, date normalization, exception
# handling, and dictionary aggregation using only standard Python libraries.

from datetime import datetime

# Simulated raw pipe-delimited export with duplicates, bad rows, and messy formatting
RAW_LOG_LINES = [
    "TXN001 | 2026-01-03 | kanpur | Electronics | Rs. 12,500 | COMPLETED",
    "TXN002 | 04/01/2026 | Lucknow | Clothing | Rs. 3,200 | COMPLETED",
    "TXN001 | 2026-01-03 | kanpur | Electronics | Rs. 12,500 | COMPLETED",   # duplicate ID
    "TXN003 | 2026-01-05 | VARANASI | Groceries | 1450.50 | CANCELLED",      # cancelled order
    "TXN004 | bad-date | Kanpur | Electronics | Rs. 8,900 | COMPLETED",      # corrupt date
    "TXN005 | 07-Jan-2026 | lucknow | Electronics | Rs. 22,000 | COMPLETED",
    "TXN006 | 2026-01-09 | Kanpur | Clothing | N/A | COMPLETED",               # corrupt amount
    "TXN007 | 2026-01-11 | Agra | Groceries | Rs. 2,750 | COMPLETED",
]


def parse_date_safe(text):
    for fmt in ("%Y-%m-%d", "%d/%m/%Y", "%d-%b-%Y"):
        try:
            return datetime.strptime(text.strip(), fmt).strftime("%Y-%m-%d")
        except ValueError:
            continue
    raise ValueError(f"Unrecognized date: {text}")


def parse_amount_safe(text):
    cleaned = text.replace("Rs.", "").replace(",", "").strip()
    val = float(cleaned)
    if val < 0:
        raise ValueError("Negative amount")
    return val


def process_order_logs(lines):
    seen_ids = set()
    clean_orders = []
    skipped_count = 0

    for line_no, line in enumerate(lines, start=1):
        parts = [col.strip() for col in line.split("|")]
        if len(parts) != 6:
            skipped_count += 1
            continue

        txn_id, raw_date, raw_city, raw_cat, raw_amt, status = parts

        # Deduplicate by transaction ID
        if txn_id in seen_ids:
            skipped_count += 1
            continue
        seen_ids.add(txn_id)

        # Ignore cancelled orders from revenue calculation
        if status.upper() != "COMPLETED":
            skipped_count += 1
            continue

        try:
            clean_date = parse_date_safe(raw_date)
            amount = parse_amount_safe(raw_amt)
        except ValueError:
            skipped_count += 1
            continue

        clean_orders.append({
            "txn_id": txn_id,
            "date": clean_date,
            "city": raw_city.title(),
            "category": raw_cat.title(),
            "amount": amount,
        })

    return clean_orders, skipped_count


if __name__ == "__main__":
    orders, skipped = process_order_logs(RAW_LOG_LINES)

    # Summarize revenue by city
    city_revenue = {}
    for o in orders:
        city_revenue[o["city"]] = city_revenue.get(o["city"], 0.0) + o["amount"]

    print(f"Valid Completed Orders: {len(orders)} | Skipped/Duplicate/Invalid: {skipped}")
    print("Clean Records:")
    for item in orders:
        print(" ", item)
    print("Revenue by City:", city_revenue)
