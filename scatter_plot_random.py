import matplotlib.pyplot as plt
import numpy as np
import random
import string
import os

# Generate random data
x = np.random.uniform(0, 100, 100)
y = np.random.uniform(0, 100, 100)

# Generate random filename
random_number = random.randint(1000, 9999)
filename = f"scatter_plot_{random_number}.png"

# Create scatter plot
plt.figure(figsize=(10, 8))
plt.scatter(x, y, c='blue', alpha=0.6)
plt.title('Scatter Plot')
plt.xlabel('X Values')
plt.ylabel('Y Values')

# Save the plot to a file with random name
plt.savefig(filename)
plt.close()

print(f"Scatter plot saved to: {filename}")
print(f"File exists: {os.path.exists(filename)}")