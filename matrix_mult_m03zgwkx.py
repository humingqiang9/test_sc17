import numpy as np

def main():
    """
    This script demonstrates matrix multiplication using NumPy.
    It creates two random matrices and multiplies them together.
    """
    print("NumPy Matrix Multiplication Example")
    print("=" * 35)
    
    # Create two random matrices
    matrix_a = np.random.rand(3, 4)  # 3x4 matrix
    matrix_b = np.random.rand(4, 2)  # 4x2 matrix
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)  # or matrix_a @ matrix_b
    
    print("\nResult of A × B (3x2):")
    print(result)
    
    # Verify dimensions
    print(f"\nDimension check: ({matrix_a.shape[0]}×{matrix_a.shape[1]}) × ({matrix_b.shape[0]}×{matrix_b.shape[1]}) = ({result.shape[0]}×{result.shape[1]})")
    
    # Additional example with integer matrices
    print("\n" + "=" * 35)
    print("Integer Matrix Example:")
    
    int_matrix_a = np.array([[1, 2, 3],
                             [4, 5, 6]])
    int_matrix_b = np.array([[7, 8],
                             [9, 10],
                             [11, 12]])
    
    print("Integer Matrix A (2x3):")
    print(int_matrix_a)
    print("\nInteger Matrix B (3x2):")
    print(int_matrix_b)
    
    int_result = np.dot(int_matrix_a, int_matrix_b)
    print("\nResult of Integer A × B (2x2):")
    print(int_result)

if __name__ == "__main__":
    main()