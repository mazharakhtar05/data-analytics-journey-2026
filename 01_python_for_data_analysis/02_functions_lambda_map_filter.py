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

# Sort by units sold (index 2), highest first
top_selling = sorted(products, key=lambda item: item[2], reverse=True)
print("Top Selling Product:", top_selling[0])

# Sort by total revenue generated (price * units_sold)
by_revenue = sorted(products, key=lambda item: item[1] * item[2], reverse=True)
print("Highest Revenue Product:", by_revenue[0])


# ---------------------------------------------------------
# 3. Pairing Columns with zip() and Tracking Rows with enumerate()
# ---------------------------------------------------------
headers = ["city", "orders", "avg_ticket"]
row_values = ["Kanpur", 320, 645.5]

# Combine two parallel lists into a dictionary record
record = dict(zip(headers, row_values))
print("Zipped Record:", record)

# enumerate() helps log exact row numbers when scanning dirty rows
raw_cities = ["kanpur", "LUCKNOW", "", "varanasi", None]
for idx, city in enumerate(raw_cities, start=1):
    if not city:
        print(f"Row {idx}: Missing city value")
    else:
        print(f"Row {idx}: {city.strip().title()}")


# ---------------------------------------------------------
# 4. filter() and map() vs Comprehensions
# ---------------------------------------------------------
# Keep only valid positive prices
valid_only = list(filter(lambda x: x > 0, cleaned_prices))
# Apply 18% GST to each valid price
with_gst = list(map(lambda x: round(x * 1.18, 2), valid_only))
print("Valid Prices with 18% GST:", with_gst)
