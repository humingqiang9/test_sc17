-- Math Utils Package Body
with Ada.Text_IO;
use Ada.Text_IO;

package body math_utils_15ead7a0ac116555 is

   -- Basic arithmetic operations
   function Add (A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   function Subtract (A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;

   function Multiply (A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;

   function Divide (A, B : Integer) return Float is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return Float (A) / Float (B);
   end Divide;

   -- Power function
   function Power (Base : Integer; Exponent : Positive) return Integer is
      Result : Integer := 1;
   begin
      for I in 1 .. Exponent loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;

   -- Square root using Newton's method
   function Square_Root (X : Float) return Float is
      Guess : Float := X / 2.0;
      Epsilon : constant := 0.00001;
      New_Guess : Float;
   begin
      if X < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;

      loop
         New_Guess := (Guess + X / Guess) / 2.0;
         if abs (New_Guess - Guess) < Epsilon then
            return New_Guess;
         end if;
         Guess := New_Guess;
      end loop;
   end Square_Root;

   -- Factorial function
   function Factorial (N : Positive) return Long_Long_Integer is
   begin
      if N = 1 then
         return 1;
      else
         return Long_Long_Integer (N) * Factorial (N - 1);
      end if;
   end Factorial;

end math_utils_15ead7a0ac116555;
