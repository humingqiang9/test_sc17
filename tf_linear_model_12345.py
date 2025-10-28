import tensorflow as tf
import numpy as np

# Generate synthetic data for linear regression
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

print("Data shape:", X.shape, y.shape)

# Create a simple model using TensorFlow's functional API
inputs = tf.keras.Input(shape=(1,))
outputs = tf.keras.layers.Dense(1)(inputs)
model = tf.keras.Model(inputs=inputs, outputs=outputs)

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Display model summary
print("\nModel Summary:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(X, y, epochs=5, verbose=1)

# Get the learned parameters
weights, bias = model.layers[1].get_weights()  # The dense layer is at index 1
print(f"\nLearned weight: {weights[0][0]:.3f}")
print(f"Learned bias: {bias[0]:.3f}")

# Make predictions
predictions = model.predict(X[:5])  # Just predict first 5 samples
print(f"\nFirst 5 predictions: {predictions.flatten()}")
print(f"Actual values: {y[:5].flatten()}")

# Print final loss
final_loss = history.history['loss'][-1]
print(f"\nFinal loss: {final_loss:.6f}")

print("\nLinear regression model built successfully!")