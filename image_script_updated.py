import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a simple image
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    img[:] = [255, 100, 0]  # Blue background
    
    # Draw some text to make the image recognizable
    cv2.putText(img, 'OpenCV Image', (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Since we can't display in a headless environment, we'll save the image instead
    cv2.imwrite('loaded_image.jpg', img)
    print("Image created and saved as 'loaded_image.jpg'")
    
    # Save the script itself to a randomly named .py file
    random_filename = generate_random_filename()
    script_content = '''import cv2
import numpy as np

# Create a simple image
img = np.zeros((300, 300, 3), dtype=np.uint8)
img[:] = [255, 100, 0]  # Blue background

# Draw some text to make the image recognizable
cv2.putText(img, 'OpenCV Image', (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Save the image
cv2.imwrite('output_image.jpg', img)
print("Image created and saved as 'output_image.jpg'")
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")

if __name__ == "__main__":
    main()