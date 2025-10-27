#!/usr/bin/env python3
"""
Python script to simulate the F# number processing program functionality
"""

import random
import string
import os

def sum_list(lst):
    """Calculate the sum of a list"""
    return sum(lst)

def average_list(lst):
    """Calculate the average of a list"""
    if not lst:
        return 0.0
    return float(sum_list(lst)) / len(lst)

def max_list(lst):
    """Find the maximum value in a list"""
    if not lst:
        return None
    return max(lst)

def min_list(lst):
    """Find the minimum value in a list"""
    if not lst:
        return None
    return min(lst)

def square_list(lst):
    """Square each number in the list"""
    return [x * x for x in lst]

def positive_only(lst):
    """Filter out negative numbers"""
    return [x for x in lst if x >= 0]

def main():
    # Sample list of numbers to process (simulating the F# program's input)
    numbers = [1, 2, 3, 4, 5, -2, 8, -1, 10]
    
    # Process the list
    sum_result = sum_list(numbers)
    avg = average_list(numbers)
    max_val = max_list(numbers)
    min_val = min_list(numbers)
    squared = square_list(numbers)
    positives = positive_only(numbers)
    
    # Additional processing
    evens = [x for x in numbers if x % 2 == 0]
    product = 1
    for num in numbers:
        product *= num
    
    # Format the output to simulate what the F# program would have produced
    output_lines = [
        f"Original list: {numbers}",
        f"Sum: {sum_result}",
        f"Average: {avg:.2f}",
        f"Max: {max_val}",
        f"Min: {min_val}",
        f"Squared list: {squared}",
        f"Positive numbers only: {positives}",
        f"Even numbers: {evens}",
        f"Product of all numbers: {product}"
    ]
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    output_filename = f"output/{random_name}.txt"
    
    # Ensure output directory exists
    os.makedirs("output", exist_ok=True)
    
    # Write the output to the file
    with open(output_filename, 'w') as f:
        for line in output_lines:
            f.write(line + '\n')
    
    print(f"F# program simulation output saved to: {output_filename}")
    print("\nOutput contents:")
    for line in output_lines:
        print(line)

if __name__ == "__main__":
    main()