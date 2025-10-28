C     Fortran子程序计算向量点积
      SUBROUTINE DOT_PRODUCT_VEC(N, A, B, RESULT)
C
C     参数:
C     N      - 向量的维数
C     A, B   - 输入向量 (数组)
C     RESULT - 点积结果
C
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
C
      RESULT = 0.0
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
C
      RETURN
      END
C
C     主程序示例
      PROGRAM TEST_DOT_PRODUCT
      INTEGER N
      PARAMETER (N = 3)
      REAL A(N), B(N), RESULT
      INTEGER I
C
      WRITE(*,*) '输入向量A的元素:'
      DO I = 1, N
        A(I) = I  ! 示例: A = [1, 2, 3]
      END DO
C
      WRITE(*,*) '输入向量B的元素:'
      DO I = 1, N
        B(I) = I*2  ! 示例: B = [2, 4, 6]
      END DO
C
      CALL DOT_PRODUCT_VEC(N, A, B, RESULT)
C
      WRITE(*,*) '向量A: '
      DO I = 1, N
        WRITE(*,*) A(I)
      END DO
C
      WRITE(*,*) '向量B: '
      DO I = 1, N
        WRITE(*,*) B(I)
      END DO
C
      WRITE(*,*) '点积结果: ', RESULT
C
      STOP
      END