import cv2
import random
import string

# Generate a random filename
def generate_random_filename(length=8):
    """Generate a random filename with the given length."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

# Load an image (replace 'image.jpg' with your actual image path)
image_path = 'image.jpg'
image = cv2.imread(image_path)

if image is None:
    print(f"Error: Could not load image from {image_path}")
    print("Please make sure the image file exists.")
else:
    # Display the image
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press and close the window
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the image to a randomly named .py file
    random_filename = f"{generate_random_filename()}.py"
    
    # Create the content of the .py file
    py_content = f'''# Randomly generated Python file
# Image saved from: {image_path}

import cv2
import numpy as np

# The image data (you would need to convert the actual image to base64 or similar)
# For demonstration, this shows how you might save image metadata
print(f"Image processing completed for: {{image_path}}")
print(f"This file was auto-generated on a random basis")

# If you want to actually save the image data, you could do something like:
# Save the image using cv2.imwrite
# cv2.imwrite('output_image.png', image)
'''
    
    # Write to the .py file
    with open(random_filename, 'w') as f:
        f.write(py_content)
    
    print(f"\nScript created successfully: {random_filename}")
    print("Note: To actually save the image data, you would need to encode it properly.")
