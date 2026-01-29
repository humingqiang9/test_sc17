-- Math Utils Package Specification
package math_utils_15ead7a0ac116555 is
   -- Basic arithmetic operations
   function Add (A, B : Integer) return Integer;
   function Subtract (A, B : Integer) return Integer;
   function Multiply (A, B : Integer) return Integer;
   function Divide (A, B : Integer) return Float;

   -- Power and square root
   function Power (Base : Integer; Exponent : Positive) return Integer;
   function Square_Root (X : Float) return Float;

   -- Mathematical constants
   Pi : constant := 3.14159265358979;
   E  : constant := 2.71828182845905;

   -- Factorial
   function Factorial (N : Positive) return Long_Long_Integer;
end math_utils_15ead7a0ac116555;
