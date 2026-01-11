# Topic: Standardizing Dates & Cleaning Messy Strings
# Jan 2026 - Practice Notes
# Why this matters: Inconsistent date strings ('2026/01/05' vs '05-Jan-2026') and
# noisy text fields (extra spaces, phone formats, SKUs) break joins and groupbys
# if not normalized early.

from datetime import datetime
import re

# ---------------------------------------------------------
# 1. Parsing Multiple Date Formats into ISO Standard (YYYY-MM-DD)
# ---------------------------------------------------------
messy_dates = ["2026-01-04", "08/01/2026", "15-Jan-2026", "2026/01/22", "invalid_date"]
supported_formats = ["%Y-%m-%d", "%d/%m/%Y", "%d-%b-%Y", "%Y/%m/%d"]


def normalize_date(date_str):
    for fmt in supported_formats:
        try:
            dt = datetime.strptime(date_str.strip(), fmt)
            return dt.strftime("%Y-%m-%d")
        except ValueError:
            continue
    return None


standardized_dates = [normalize_date(d) for d in messy_dates]
print("Standardized Dates:", standardized_dates)

# Computing tenure / days between two dates
signup = datetime.strptime("2025-11-10", "%Y-%m-%d")
last_active = datetime.strptime("2026-01-25", "%Y-%m-%d")
tenure_days = (last_active - signup).days
print(f"Customer Tenure: {tenure_days} days")


# ---------------------------------------------------------
# 2. String Normalization & Regex Extraction
# ---------------------------------------------------------
raw_contacts = [
    "  rahul sharma | +91-98765 43210 | SKU: ELEC-4092  ",
    "NEHA VERMA|919123456789|SKU: HOME-1104",
    "  amit_kumar | 99887-76655 | SKU: FASH-8821 ",
]

cleaned_contacts = []
for entry in raw_contacts:
    parts = [p.strip() for p in entry.split("|")]
    name = parts[0].replace("_", " ").title()

    # Keep only last 10 digits of phone number
    digits_only = re.sub(r"\D", "", parts[1])
    phone_10 = digits_only[-10:] if len(digits_only) >= 10 else None

    # Extract product code after 'SKU:'
    sku_match = re.search(r"SKU:\s*([A-Z]+-\d+)", parts[2])
    sku = sku_match.group(1) if sku_match else "UNKNOWN"

    cleaned_contacts.append({"name": name, "phone": phone_10, "sku": sku})

for c in cleaned_contacts:
    print(c)
