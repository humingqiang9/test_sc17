import tensorflow as tf
import numpy as np
import random

# Set random seed for reproducibility
random_seed = random.randint(1, 10000)
tf.random.set_seed(random_seed)
np.random.seed(random_seed)
random.seed(random_seed)

print("TensorFlow version:", tf.__version__)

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

# Build a simple linear regression model using Keras
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model with a simpler optimizer
model.compile(
    optimizer=tf.keras.optimizers.SGD(learning_rate=0.01),
    loss='mean_squared_error',
    metrics=['mae']
)

# Print model summary
print("\nModel Summary:")
model.summary()

# Train the model with fewer epochs
print("\nTraining the model...")
history = model.fit(
    X_train, y_train,
    epochs=20,  # Reduced epochs for faster execution
    batch_size=16,
    validation_split=0.2,
    verbose=1
)

# Evaluate the model
print("\nEvaluating the model...")
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss (MSE): {test_loss:.4f}")
print(f"Test MAE: {test_mae:.4f}")

# Get the learned weights and bias
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.4f} (true: {true_weights})")
print(f"Learned bias: {bias[0]:.4f} (true: {true_bias})")

# Make predictions
sample_predictions = model.predict(X_test[:5])
print("\nSample predictions vs actual values:")
for i in range(5):
    print(f"X: {X_test[i][0]:.3f}, Predicted: {sample_predictions[i][0]:.3f}, Actual: {y_test[i][0]:.3f}")

print("\nLinear regression model created and trained successfully!")