import pytest
import random
import string


def reverse_string(s):
    """Function to reverse a string."""
    return s[::-1]


def test_string_reversal():
    """Test function to test string reversal with various inputs."""
    # Test with simple string
    assert reverse_string("hello") == "olleh"
    
    # Test with empty string
    assert reverse_string("") == ""
    
    # Test with single character
    assert reverse_string("a") == "a"
    
    # Test with palindrome
    assert reverse_string("racecar") == "racecar"
    
    # Test with numbers
    assert reverse_string("12345") == "54321"
    
    # Test with mixed case
    assert reverse_string("Hello World") == "dlroW olleH"
    
    # Test with special characters
    assert reverse_string("!@#$%") == "%$#@!"
    
    # Generate a random string for additional testing
    random_str = ''.join(random.choices(string.ascii_letters + string.digits + string.punctuation, k=20))
    reversed_random_str = reverse_string(random_str)
    assert reversed_random_str == random_str[::-1]
    
    # Double reversal should return original string
    original = "pytest is awesome"
    assert reverse_string(reverse_string(original)) == original


if __name__ == "__main__":
    # Run the test manually if executed as a script
    test_string_reversal()
    print("All tests passed!")