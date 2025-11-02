import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import random
import string

# Generate a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Create a simple Keras model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,)),  # Example: 10 neurons with ReLU activation
])

# Print model summary
model.summary()

# The model is now created with one dense layer
print("Keras model with one dense layer created successfully!")