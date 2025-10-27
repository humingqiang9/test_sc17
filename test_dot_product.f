C     Test program for dot product subroutine
      PROGRAM TEST_DOT_PRODUCT
      IMPLICIT NONE
      INTEGER N
      PARAMETER (N = 5)
      REAL A(N), B(N), RESULT
      INTEGER I
      
C     Initialize test vectors
      DO I = 1, N
         A(I) = REAL(I)
         B(I) = REAL(I * 2)
      END DO
      
C     Calculate dot product
      CALL DOT_PRODUCT_VEC(A, B, N, RESULT)
      
C     Print result
      PRINT *, 'Vector A:'
      DO I = 1, N
         PRINT *, A(I)
      END DO
      
      PRINT *, 'Vector B:'
      DO I = 1, N
         PRINT *, B(I)
      END DO
      
      PRINT *, 'Dot Product: ', RESULT
      
      STOP
      END
      
C     Fortran subroutine to calculate dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(A, B, N, RESULT)
      IMPLICIT NONE
      INTEGER N, I
      REAL A(N), B(N), RESULT
      
      RESULT = 0.0
      DO I = 1, N
         RESULT = RESULT + A(I) * B(I)
      END DO
      RETURN
      END