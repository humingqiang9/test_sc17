import os
import random
import string

def generate_random_filename(extension=".py", length=10):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=length))
    return f"{random_name}{extension}"

def save_script_to_random_file(source_file, destination_dir="."):
    """Save the content of source_file to a randomly named file in destination_dir."""
    # Read the content of the source file
    with open(source_file, 'r') as f:
        content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the full path for the destination file
    destination_path = os.path.join(destination_dir, random_filename)
    
    # Write the content to the destination file
    with open(destination_path, 'w') as f:
        f.write(content)
    
    print(f"Script saved to: {destination_path}")
    return destination_path

if __name__ == "__main__":
    # Save the API script to a randomly named file
    saved_file = save_script_to_random_file("api_script.py", ".")
    print(f"Successfully saved the API script to {saved_file}")