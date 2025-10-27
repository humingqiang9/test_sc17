import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    # Create a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"{random_string}_{timestamp}{extension}"

def main():
    try:
        # Create a sample image (since we don't have a specific image to load)
        # In a real scenario, you would load an actual image file
        sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_image[:] = [255, 100, 50]  # Fill with orange color
        
        # Draw some shapes to make the image more interesting
        cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.putText(sample_image, 'OpenCV Test', (70, 150), 
                    cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        
        # Try to display the image (will fail in headless environments)
        try:
            cv2.imshow('Sample Image', sample_image)
            print("Displaying image. Press any key to continue...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except cv2.error as e:
            print(f"Could not display image (headless environment): {e}")
        
        # Save the image to demonstrate the functionality
        cv2.imwrite('sample_output.jpg', sample_image)
        print("Image saved as 'sample_output.jpg'")
        
    except Exception as e:
        print(f"Error during image operations: {e}")
        # Continue with file creation even if image operations fail
    
    # Generate a random Python filename
    random_py_filename = generate_random_filename(".py")
    print(f"Generated random Python filename: {random_py_filename}")
    
    # For demonstration, we'll create a new Python file with basic OpenCV code
    opencv_code = '''import cv2
import numpy as np

# Load an image (in this example, we'll create a simple one)
try:
    image = np.zeros((200, 200, 3), dtype=np.uint8)
    image[:] = [100, 150, 200]  # Blue color background

    # Try to display the image (will fail in headless environments)
    try:
        cv2.imshow("Randomly Named Script", image)
        print("Press any key to close the image window...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error as e:
        print(f"Could not display image (headless environment): {e}")
except Exception as e:
    print(f"Error in OpenCV operations: {e}")
'''
    
    # Write the code to the randomly named file
    with open(random_py_filename, 'w') as f:
        f.write(opencv_code)
    
    print(f"Created new Python file: {random_py_filename}")

if __name__ == "__main__":
    main()