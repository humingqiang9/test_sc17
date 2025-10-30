import random
import string
import os

def generate_factorial_function():
    """Generate the factorial function code as a string."""
    factorial_code = '''def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
        TypeError: If n is not an integer
    """
    if not isinstance(n, int):
        raise TypeError("Input must be an integer")
    
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    
    if n == 0 or n == 1:
        return 1
    
    result = 1
    for i in range(2, n + 1):
        result *= i
    
    return result


# Example usage
if __name__ == "__main__":
    print(f"Factorial of 5: {factorial(5)}")
    print(f"Factorial of 0: {factorial(0)}")
    print(f"Factorial of 1: {factorial(1)}")
'''
    return factorial_code

def save_factorial_to_random_file():
    """Save the factorial function to a randomly named Python file."""
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Get the factorial function code
    factorial_code = generate_factorial_function()
    
    # Write the code to the random file
    filepath = os.path.join('/workspace', random_filename)
    with open(filepath, 'w') as file:
        file.write(factorial_code)
    
    print(f"Factorial function saved to: {filepath}")
    return filepath

# Run the function to create the random file
if __name__ == "__main__":
    save_factorial_to_random_file()