import requests
import random
import string
import os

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
        
        # Get the current script's content
        current_file_path = os.path.abspath(__file__)
        with open(current_file_path, 'r') as f:
            script_content = f.read()
        
        # Generate random filename
        random_filename = generate_random_filename()
        print(f"Saving script with random name: {random_filename}")
        
        # Save the script content to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script saved as {random_filename}")

if __name__ == "__main__":
    main()