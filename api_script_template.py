import requests
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def call_rest_api():
    """Call a REST API and return the response"""
    # Using JSONPlaceholder as a sample API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error calling API: {e}")
        return None

def save_script_with_random_name():
    """Save this script with a random name"""
    # Get the content of this script
    script_content = '''import requests
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def call_rest_api():
    """Call a REST API and return the response"""
    # Using JSONPlaceholder as a sample API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error calling API: {e}")
        return None

def main():
    print("Calling REST API...")
    data = call_rest_api()
    
    if data:
        print("API response received:")
        print(data)
        
        # Generate random filename
        random_filename = generate_random_filename()
        print(f"Saving script with random name: {random_filename}")
        
        # Save the script content to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script saved as {random_filename}")

if __name__ == "__main__":
    main()
'''
    
    # Generate random filename
    random_filename = generate_random_filename()
    print(f"Saving script with random name: {random_filename}")
    
    # Save the script content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as {random_filename}")

def main():
    print("Calling REST API...")
    data = call_rest_api()
    
    if data:
        print("API response received:")
        print(data)
        
        # Now save this script with a random name
        save_script_with_random_name()

if __name__ == "__main__":
    main()