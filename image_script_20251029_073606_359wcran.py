import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"image_script_{timestamp}_{random_string}.py"

def main():
    # Try to load a sample image (you can replace this with your own image path)
    # For demonstration, let's create a simple synthetic image if no image is provided
    if len(sys.argv) > 1:
        image_path = sys.argv[1]
        image = cv2.imread(image_path)
        if image is None:
            print(f"Could not load image from {image_path}")
            # Create a synthetic image instead
            image = np.zeros((300, 300, 3), dtype=np.uint8)
            image[:] = [255, 100, 100]  # Blue color background
            cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
            cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
            print("Created a synthetic image for demonstration")
    else:
        # Create a synthetic image for demonstration
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        image[:] = [255, 100, 100]  # Blue color background
        cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
        cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        print("No image path provided, created a synthetic image for demonstration")

    # Since we're likely in a headless environment, skip GUI display
    # and save the image instead
    print("Running in headless environment, saving image to file instead of displaying...")
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    image_filename = f"displayed_image_{timestamp}_{random_string}.png"
    cv2.imwrite(image_filename, image)
    print(f"Image saved as: {image_filename}")
    
    # Save this script with a randomly generated name
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write to the new random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    main()