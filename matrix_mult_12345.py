import numpy as np

def main():
    # Create two random matrices
    matrix_a = np.random.rand(3, 4)
    matrix_b = np.random.rand(4, 2)
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    
    print("\nResult of matrix multiplication (A * B, 3x2):")
    print(result)
    
    # Also demonstrate using the @ operator for matrix multiplication
    result_operator = matrix_a @ matrix_b
    print("\nResult using @ operator (should be the same):")
    print(result_operator)
    
    # Verify both methods give the same result
    print("\nBoth methods give the same result:", np.allclose(result, result_operator))

if __name__ == "__main__":
    main()