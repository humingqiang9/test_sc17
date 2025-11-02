import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Keras model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,)),  # 10 neurons with ReLU activation
])

# Model summary
model.summary()
