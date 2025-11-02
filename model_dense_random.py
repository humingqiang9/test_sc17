import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a Keras model with one dense layer
model = keras.Sequential([
    layers.Dense(32, activation='relu', input_shape=(10,))  # Single dense layer with 32 units
])

# Print model summary
model.summary()

# Compile the model
model.compile(optimizer='adam', loss='mse', metrics=['mae'])

print("Keras model with one dense layer created successfully!")