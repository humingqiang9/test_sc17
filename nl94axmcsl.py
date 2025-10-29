import cv2
import numpy as np

# Create a simple image
img = np.zeros((300, 300, 3), dtype=np.uint8)
img[:] = [255, 100, 0]  # Blue background

# Draw some text to make the image recognizable
cv2.putText(img, 'OpenCV Image', (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Save the image
cv2.imwrite('output_image.jpg', img)
print("Image created and saved as 'output_image.jpg'")
