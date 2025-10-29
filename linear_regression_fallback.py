import numpy as np
import random

# Set random seed for reproducibility
random_seed = random.randint(1, 10000)
np.random.seed(random_seed)
random.seed(random_seed)

print("Creating a linear regression model simulation...")

# Generate sample data for linear regression
num_samples = 100
X = np.random.randn(num_samples, 1).astype(np.float32)
true_weights = 2.5
true_bias = 0.5
y = true_weights * X + true_bias + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)

# Split data into train and test sets
split_idx = int(0.8 * num_samples)
X_train, X_test = X[:split_idx], X[split_idx:]
y_train, y_test = y[:split_idx], y[split_idx:]

# Use normal equation to find optimal parameters: theta = (X^T * X)^(-1) * X^T * y
# Add bias column to X
X_train_with_bias = np.c_[np.ones(X_train.shape[0]), X_train]  # Add x0 = 1 to each instance

# Calculate optimal parameters using normal equation
theta_best = np.linalg.inv(X_train_with_bias.T.dot(X_train_with_bias)).dot(X_train_with_bias.T).dot(y_train)

# Extract weight and bias
calculated_bias = theta_best[0][0]
calculated_weight = theta_best[1][0]

print(f"\nCalculated bias: {calculated_bias:.4f} (true: {true_bias})")
print(f"Calculated weight: {calculated_weight:.4f} (true: {true_weights})")

# Make predictions on test set
X_test_with_bias = np.c_[np.ones(X_test.shape[0]), X_test]
y_pred = X_test_with_bias.dot(theta_best)

# Calculate metrics
mse = np.mean((y_test - y_pred) ** 2)
mae = np.mean(np.abs(y_test - y_pred))

print(f"\nModel Performance:")
print(f"MSE: {mse:.4f}")
print(f"MAE: {mae:.4f}")

# Show sample predictions
print("\nSample predictions vs actual values:")
for i in range(5):
    print(f"X: {X_test[i][0]:.3f}, Predicted: {y_pred[i][0]:.3f}, Actual: {y_test[i][0]:.3f}")

print("\nLinear regression model created and trained successfully using numpy!")

# Try to import and use TensorFlow if available
try:
    import tensorflow as tf
    print(f"\nTensorFlow version: {tf.__version__}")
    
    # Create a simple TensorFlow model
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,))
    ])
    
    model.compile(optimizer='sgd', loss='mse', metrics=['mae'])
    
    # Train the model
    model.fit(X_train, y_train, epochs=20, verbose=0)
    
    # Evaluate
    test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
    
    # Get learned parameters
    weights, bias = model.layers[0].get_weights()
    print(f"\nTensorFlow Model Results:")
    print(f"Learned bias: {bias[0]:.4f} (true: {true_bias})")
    print(f"Learned weight: {weights[0][0]:.4f} (true: {true_weights})")
    print(f"Test Loss: {test_loss:.4f}")
    
except ImportError:
    print("\nTensorFlow not available in this environment, but numpy implementation works!")

print("\nScript completed successfully!")