import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return filename + '.py'

def iterate_with_function(arr, func):
    """Iterate through array using a function (similar to Ruby blocks)"""
    for element in arr:
        func(element)

def iterate_with_index(arr, func):
    """Iterate through array with index using a function"""
    for index, element in enumerate(arr):
        func(index, element)

# Example array
array = [1, 2, 3, 4, 5, "hello", "world"]

# Python code that demonstrates iterating through an array similar to Ruby blocks
python_code = f'''
#!/usr/bin/env python3

# Example array
array = {array}

print("Original array:", array)

print("\\nUsing for loop to iterate through array:")
for element in array:
    print("Element:", element)

print("\\nUsing list comprehension-like approach:")
[print("Item:", item) for item in array]

print("\\nUsing enumerate to get both index and element:")
for index, element in enumerate(array):
    print("Index:", index, "Element:", element)

print("\\nUsing map-like approach to transform elements:")
numbers = [x for x in array if isinstance(x, int)]
doubled_numbers = [num * 2 for num in numbers]
print("Doubled numbers:", doubled_numbers)
'''

# Generate a random filename
random_filename = generate_random_filename()

# Write the Python code to the randomly named file
with open(random_filename, 'w') as file:
    file.write(python_code)

print(f"Python code with array iteration saved to: {random_filename}")