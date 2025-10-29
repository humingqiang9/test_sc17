import os
import random
import string
import shutil

def generate_random_vba_filename():
    # Generate a random name with letters and numbers
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.vba"

# Read the content from the original VBA macro file
with open('/workspace/format_excel_macro.vba', 'r') as source_file:
    vba_content = source_file.read()

# Generate a random filename
random_filename = generate_random_vba_filename()
random_filepath = f'/workspace/{random_filename}'

# Write the content to the new file with random name
with open(random_filepath, 'w') as dest_file:
    dest_file.write(vba_content)

print(f"VBA macro saved to randomly named file: {random_filename}")