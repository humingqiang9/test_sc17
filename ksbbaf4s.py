import numpy as np

# Create two random matrices
matrix_a = np.random.rand(3, 4)
matrix_b = np.random.rand(4, 2)

print('Matrix A:')
print(matrix_a)
print()
print('Matrix B:')
print(matrix_b)

# Perform matrix multiplication
result = np.dot(matrix_a, matrix_b)
# Alternative: result = matrix_a @ matrix_b

print()
print('Result of matrix multiplication (A @ B):')
print(result)
print()
print(f'Shape of result: {result.shape}')
