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
