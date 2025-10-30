import os
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .vba extension"""
    # Create a random name using letters and numbers
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"macro_{random_part}_{timestamp}.vba"

def main():
    # Read the VBA macro content
    with open('format_excel_macro.bas', 'r') as file:
        macro_content = file.read()
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(macro_content)
    
    print(f"VBA macro saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    main()