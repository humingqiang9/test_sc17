package body Math_Pkg is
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
      Temp_Exponent : Integer := Integer(Exponent);
   begin
      -- Simple implementation for integer exponents
      if Exponent = Float(Temp_Exponent) and then Temp_Exponent >= 0 then
         for I in 1 .. Temp_Exponent loop
            Result := Result * Base;
         end loop;
      else
         -- For non-integer exponents, we'll raise an exception for now
         raise Program_Error with "Non-integer exponents not implemented";
      end if;
      return Result;
   end Power;
   
   function Square_Root(Value : in Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.00001;
      Guess : Float;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      elsif Value = 0.0 then
         return 0.0;
      else
         loop
            Guess := (X + Value / X) / 2.0;
            exit when (if X > Guess then X - Guess else Guess - X) < Tolerance;
            X := Guess;
         end loop;
         return X;
      end if;
   end Square_Root;
   
   function Absolute_Value(Value : in Float) return Float is
   begin
      if Value < 0.0 then
         return -Value;
      else
         return Value;
      end if;
   end Absolute_Value;
end Math_Pkg;