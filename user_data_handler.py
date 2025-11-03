import json
import random
import string
from typing import Dict, Any


def save_user_data(user_data: Dict[str, Any]) -> str:
    """
    Manipulates a user data dictionary and saves it to a file with a random name.

    Args:
        user_data (Dict[str, Any]): Dictionary containing user data to be saved

    Returns:
        str: The name of the file where the data was saved
    """
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.json'
    
    # Save the user data to the file
    with open(random_filename, 'w', encoding='utf-8') as file:
        json.dump(user_data, file, ensure_ascii=False, indent=4)
    
    return random_filename


def load_user_data(filename: str) -> Dict[str, Any]:
    """
    Loads user data from a JSON file.

    Args:
        filename (str): The name of the file to load data from

    Returns:
        Dict[str, Any]: Dictionary containing the loaded user data
    """
    with open(filename, 'r', encoding='utf-8') as file:
        return json.load(file)


# Example usage
if __name__ == "__main__":
    # Sample user data
    user_info = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "preferences": {
            "theme": "dark",
            "language": "en"
        }
    }
    
    # Save the user data to a file with a random name
    saved_filename = save_user_data(user_info)
    print(f"User data saved to: {saved_filename}")
    
    # Load the data back to verify
    loaded_data = load_user_data(saved_filename)
    print("Loaded data:", loaded_data)