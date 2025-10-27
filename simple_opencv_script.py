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
    print("Creating OpenCV script with random filename...")
    
    # Generate a random Python filename
    random_py_filename = generate_random_filename(".py")
    print(f"Generated random Python filename: {random_py_filename}")
    
    # Create OpenCV code that loads and processes an image
    opencv_code = '''import cv2
import numpy as np
import os

def main():
    # Example of loading an image (will create a sample if no image exists)
    image_path = 'sample.jpg'  # You can replace this with your image path
    
    # Create a sample image if one doesn't exist
    if not os.path.exists(image_path):
        print("Sample image not found, creating a simple one...")
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [100, 150, 200]  # Blue color background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.putText(sample_img, 'Sample', (100, 150), 
                    cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(image_path, sample_img)
        img = sample_img
        print(f"Created sample image: {image_path}")
    else:
        # Load an existing image
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image: {image_path}")
            return
    
    print(f"Image loaded with shape: {img.shape}")
    
    # Process the image (for example, convert to grayscale)
    gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
    print("Converted image to grayscale")
    
    # Save processed image
    output_path = 'processed_' + os.path.basename(image_path)
    cv2.imwrite(output_path, gray)
    print(f"Saved processed image as: {output_path}")
    
    # Try to display the original and processed images (will fail in headless environments)
    try:
        cv2.imshow('Original Image', img)
        cv2.imshow('Processed Image', gray)
        print("Press any key to close image windows...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error:
        print("Could not display images (running in headless environment)")

if __name__ == "__main__":
    main()
'''

    # Write the code to the randomly named file
    with open(random_py_filename, 'w') as f:
        f.write(opencv_code)
    
    print(f"Created new Python file: {random_py_filename}")
    print("Content of the file:")
    print("-" * 50)
    print(opencv_code)

if __name__ == "__main__":
    main()