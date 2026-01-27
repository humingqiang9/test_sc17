      SUBROUTINE VECTOR_DOT_PRODUCT(A, B, N, RESULT)
C     计算两个向量的点积
C     A - 第一个向量
C     B - 第二个向量
C     N - 向量维度
C     RESULT - 点积结果
      INTEGER N
      REAL*8 A(N), B(N), RESULT
      
      INTEGER I
      
      RESULT = 0.0D0
      
      DO 10 I = 1, N
         RESULT = RESULT + A(I) * B(I)
   10 CONTINUE
      
      RETURN
      END