import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a Keras model with one dense layer
model = keras.Sequential([
    layers.Dense(32, activation='relu', input_shape=(15,))  # Single dense layer with 32 neurons
])

# Compile the model
model.compile(
    optimizer='sgd',
    loss='mean_squared_error',
    metrics=['mae']
)

# Display model architecture
model.summary()

# Generate sample data
X = np.random.random((200, 15))
y = np.random.random((200, 1))

# Brief training
model.fit(X, y, epochs=2, verbose=0)

print("Keras model with one dense layer has been created and trained!")
print(f"Model input shape: {model.input_shape}")
print(f"Model output shape: {model.output_shape}")