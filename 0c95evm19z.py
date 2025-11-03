import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for linear regression
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    # Linear relationship: y = 2*x + 1 + noise
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
    return X, y

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Generate training data
X_train, y_train = generate_data(1000)

# Train the model
print("Training the model...")
history = model.fit(X_train, y_train, epochs=50, verbose=0)

# Test the model
X_test, y_test = generate_data(100)
predictions = model.predict(X_test)

print("Model training completed!")
print(f"Sample prediction: {predictions[0][0]:.2f}, Actual: {y_test[0][0]:.2f}")

# Save the model
model_name = 'linear_regression_model.h5'
model.save(model_name)
print(f"Model saved as {model_name}")