# Topic: Reusable Cleaning Functions, Lambda, Zip & Enumerate
# Jan 2026 - Practice Notes
# Why this matters: Instead of copy-pasting cleaning logic for every column,
# small helper functions make data pipelines readable and easy to debug.

# ---------------------------------------------------------
# 1. Writing Defensive Helper Functions
# ---------------------------------------------------------
def clean_price(raw_val, default=0.0):
    """Converts messy price strings like 'Rs. 1,250.50' or None into a clean float."""
    if raw_val is None:
        return default
    if isinstance(raw_val, (int, float)):
        return float(raw_val)

    cleaned = str(raw_val).replace("Rs.", "").replace(",", "").strip()
    try:
        return float(cleaned)
    except ValueError:
        return default


sample_prices = ["Rs. 1,499", " 850.50 ", None, "N/A", 2100]
cleaned_prices = [clean_price(p) for p in sample_prices]
print("Cleaned Prices:", cleaned_prices)


# ---------------------------------------------------------
# 2. Custom Sorting with Lambda
# ---------------------------------------------------------
products = [
    ("Wireless Mouse", 799, 140),
    ("Mechanical Keyboard", 3499, 55),
    ("27-inch Monitor", 16500, 22),
    ("USB-C Cable", 299, 310),
]
