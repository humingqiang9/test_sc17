import tensorflow as tf
import numpy as np
import random

print("TensorFlow version:", tf.__version__)

# Set random seed for reproducibility
random_seed = random.randint(1, 10000)
tf.random.set_seed(random_seed)
np.random.seed(random_seed)
random.seed(random_seed)

# Generate sample data for linear regression
num_samples = 100
X_data = np.random.randn(num_samples, 1).astype(np.float32)
true_weights = 2.5
true_bias = 0.5
y_data = true_weights * X_data + true_bias + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)

# Create TensorFlow variables for weights and bias
W = tf.Variable(tf.random.normal([1, 1]), name='weight')
b = tf.Variable(tf.zeros([1]), name='bias')

# Define the linear regression model
def linear_regression(x):
    return tf.add(tf.matmul(x, W), b)

# Define the loss function
def mean_square_error(y_pred, y_true):
    return tf.reduce_mean(tf.square(y_pred - y_true))

# Define the optimizer
optimizer = tf.optimizers.SGD(learning_rate=0.01)

# Training function
def run_optimization():
    with tf.GradientTape() as g:
        pred = linear_regression(X_data)
        loss = mean_square_error(pred, y_data)
    
    gradients = g.gradient(loss, [W, b])
    optimizer.apply_gradients(zip(gradients, [W, b]))
    return loss

# Training process
print("Starting training...")
for step in range(100):
    loss = run_optimization()
    if step % 20 == 0:
        print(f"Step {step}, Loss: {loss:.4f}")

# Final values
print(f"\nTrained weight: {W.numpy()[0][0]:.4f} (true: {true_weights})")
print(f"Trained bias: {b.numpy()[0]:.4f} (true: {true_bias})")

# Make predictions
predictions = linear_regression(X_data[:5])
print("\nSample predictions vs actual values:")
for i in range(5):
    print(f"X: {X_data[i][0]:.3f}, Predicted: {predictions[i][0]:.3f}, Actual: {y_data[i][0]:.3f}")

print("\nLinear regression model trained successfully using TensorFlow low-level operations!")