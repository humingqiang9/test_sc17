import os
import random
import string

# Read the VBA code from the text file
with open('/workspace/vba_fill_cells.txt', 'r') as f:
    vba_code = f.read()

# Generate a random filename with .vba extension
def generate_random_name():
    # Create a random name with 10 random characters
    random_chars = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_chars}.vba"

# Generate random filename
random_filename = generate_random_name()
full_path = os.path.join('/workspace', random_filename)

# Write the VBA code to the randomly named file
with open(full_path, 'w') as f:
    f.write(vba_code)

print(f"VBA code saved to: {full_path}")