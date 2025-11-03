import random
import string
from order_pb2 import Order, OrderItem
import os

def generate_random_filename(extension=".bin"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}{extension}"

# Create an order instance
order = Order()
order.order_id = "ORD-2023-001"
order.customer_name = "Juan Pérez"
order.customer_email = "juan.perez@example.com"
order.total_amount = 150.75
order.currency = "USD"
order.order_date = 1699123456  # Unix timestamp
order.status = "pending"

# Add some order items
item1 = order.items.add()
item1.item_id = "ITEM-001"
item1.name = "Laptop"
item1.quantity = 1
item1.unit_price = 120.00
item1.subtotal = 120.00

item2 = order.items.add()
item2.item_id = "ITEM-002"
item2.name = "Mouse"
item2.quantity = 2
item2.unit_price = 15.38
item2.subtotal = 30.75

# Generate a random filename
random_filename = generate_random_filename(".bin")

# Serialize the order to binary format and save to the random filename
with open(random_filename, 'wb') as f:
    f.write(order.SerializeToString())

print(f"Order message saved to file: {random_filename}")
print(f"Order details: {order}")