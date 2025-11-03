import requests
import json
import random
import string

def fetch_api_data(url):
    """
    Fetch data from a REST API and print the response
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        
        # Parse JSON response
        data = response.json()
        
        print(f"Status Code: {response.status_code}")
        print("Response Data:")
        print(json.dumps(data, indent=2))
        
        return data
    except requests.exceptions.RequestException as e:
        print(f"Error occurred while making the request: {e}")
        return None
    except json.JSONDecodeError as e:
        print(f"Error occurred while parsing JSON: {e}")
        return None

def main():
    # Example API - JSONPlaceholder (a fake REST API for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Making request to: {api_url}")
    result = fetch_api_data(api_url)
    
    if result:
        print("\nSuccessfully fetched data from the API!")

if __name__ == "__main__":
    main()