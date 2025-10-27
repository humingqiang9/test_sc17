import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)  # y = 2x + 1 + noise
    return X, y

# Generate training data
X_train, y_train = generate_data(1000)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X_train, y_train, epochs=50, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Show model summary
print("\nModel Summary:")
model.summary()

# Test the model
X_test, y_test = generate_data(10)
predictions = model.predict(X_test)
print(f"\nSample predictions vs actual values:")
for i in range(5):
    print(f"Input: {X_test[i][0]:.2f}, Predicted: {predictions[i][0]:.2f}, Actual: {y_test[i][0]:.2f}")

print("\nLinear regression model built and trained successfully!")