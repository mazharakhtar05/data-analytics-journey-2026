# Topic: Core Python Data Structures & Comprehensions for Data Prep
# Jan 2026 - Practice Notes
# Why this matters: Raw API responses and database exports almost always arrive
# as nested lists and dictionaries. Knowing how to reshape them quickly in pure
# Python saves a lot of headache before loading data into Pandas.

# ---------------------------------------------------------
# 1. Working with Nested Lists & Dictionaries
# ---------------------------------------------------------
raw_orders = [
    {"order_id": "ORD-101", "customer": "Aman", "items": ["Laptop", "Mouse"], "amount": 54500},
    {"order_id": "ORD-102", "customer": "Priya", "items": ["Monitor"], "amount": 18200},
    {"order_id": "ORD-103", "customer": "Aman", "items": ["Keyboard", "USB Hub"], "amount": 4300},
    {"order_id": "ORD-104", "customer": "Rohan", "items": ["Mouse", "Mousepad"], "amount": 1200},
]

# Extract total revenue across all orders using a generator expression
total_revenue = sum(order["amount"] for order in raw_orders)
print(f"Total Revenue: Rs. {total_revenue}")

# Pull unique customers using a set comprehension (much faster than checking 'not in list')
unique_customers = {order["customer"] for order in raw_orders}
print("Unique Customers:", unique_customers)

# Flatten all purchased items into one list to count product frequency
all_items = [item for order in raw_orders for item in order["items"]]
print("All Sold Items:", all_items)


# ---------------------------------------------------------
# 2. Dictionary Comprehensions & Lookups
# ---------------------------------------------------------
# Map order_id directly to amount for O(1) fast lookup
order_amount_map = {order["order_id"]: order["amount"] for order in raw_orders}
print("Lookup ORD-103:", order_amount_map.get("ORD-103", 0))

# Filter high-value orders (above 10,000) into a new dictionary
high_value_orders = {
    order["order_id"]: order["customer"]
    for order in raw_orders
    if order["amount"] > 10000
}
print("High Value Orders:", high_value_orders)


# ---------------------------------------------------------
# 3. Grouping Records Manually (Pre-Pandas GroupBy Logic)
# ---------------------------------------------------------
