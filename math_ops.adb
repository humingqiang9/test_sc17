-- Random filename for Ada math package: math_ops.adb

package Math_Ops is
   -- Function to add two numbers
   function Add(A, B : in Float) return Float;
   
   -- Function to subtract two numbers
   function Subtract(A, B : in Float) return Float;
   
   -- Function to multiply two numbers
   function Multiply(A, B : in Float) return Float;
   
   -- Function to divide two numbers
   function Divide(A, B : in Float) return Float;
   
   -- Function to calculate power
   function Power(Base, Exponent : in Float) return Float;
   
   -- Function to calculate square root
   function Square_Root(Value : in Float) return Float;
   
end Math_Ops;

package body Math_Ops is
   
   function Add(A, B : in Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : in Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : in Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : in Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : in Float) return Float is
      Result : Float := 1.0;
      I : Integer := Integer(Exponent);
   begin
      if Exponent = 0.0 then
         return 1.0;
      elsif Exponent = Float(I) and then I >= 0 then
         -- Integer positive exponent
         for J in 1..I loop
            Result := Result * Base;
         end loop;
         return Result;
      else
         -- For negative or fractional exponents, use natural logarithm and exponential
         return Float'Value(Float'Image(Base ** Exponent));
      end if;
   end Power;
   
   function Square_Root(Value : in Float) return Float is
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      return Value ** 0.5;
   end Square_Root;

end Math_Ops;