
#!/usr/bin/env python3

# Example array
array = [1, 2, 3, 4, 5, 'hello', 'world']

print("Original array:", array)

print("\nUsing for loop to iterate through array:")
for element in array:
    print("Element:", element)

print("\nUsing list comprehension-like approach:")
[print("Item:", item) for item in array]

print("\nUsing enumerate to get both index and element:")
for index, element in enumerate(array):
    print("Index:", index, "Element:", element)

print("\nUsing map-like approach to transform elements:")
numbers = [x for x in array if isinstance(x, int)]
doubled_numbers = [num * 2 for num in numbers]
print("Doubled numbers:", doubled_numbers)
