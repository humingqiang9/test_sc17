import tensorflow as tf
import numpy as np
import random

# Set random seed for reproducibility
random_seed = random.randint(1, 10000)
tf.random.set_seed(random_seed)
np.random.seed(random_seed)
random.seed(random_seed)

print("TensorFlow Linear Regression Model")

# Generate sample data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
true_weights = 3.0
true_bias = 1.5
noise = 0.5 * np.random.randn(num_samples, 1).astype(np.float32)
y = true_weights * X + true_bias + noise

# Split data into train and test sets
split_idx = int(0.8 * num_samples)
X_train, X_test = X[:split_idx], X[split_idx:]
y_train, y_test = y[:split_idx], y[split_idx:]

# Build the linear regression model using TensorFlow/Keras
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mean_absolute_error']
)

# Print model information
print("\nModel Architecture:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(
    X_train, y_train,
    epochs=50,
    batch_size=32,
    validation_split=0.2,
    verbose=0  # Set to 1 to see training progress
)

# Evaluate the model
print("\nEvaluating the model...")
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss (MSE): {test_loss:.4f}")
print(f"Test MAE: {test_mae:.4f}")

# Get the learned weights and bias
weights, bias = model.layers[0].get_weights()
print(f"\nLearned Parameters:")
print(f"Weight: {weights[0][0]:.4f} (true: {true_weights})")
print(f"Bias: {bias[0]:.4f} (true: {true_bias})")

# Make predictions
sample_predictions = model.predict(X_test[:5])
print(f"\nSample Predictions vs Actual Values:")
for i in range(5):
    print(f"X: {X_test[i][0]:.3f} -> Predicted: {sample_predictions[i][0]:.3f}, Actual: {y_test[i][0]:.3f}")

print(f"\nLinear regression model completed successfully!")