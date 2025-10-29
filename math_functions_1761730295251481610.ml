(* OCaml模块封装数学函数 *)
module MathFunctions = struct
  (* 基础运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y

  (* 幂运算和根 *)
  let power base exponent = base ** exponent
  let square x = x *. x
  let cube x = x *. x *. x
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else sqrt x

  (* 三角函数 *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  let asin x = asin x
  let acos x = acos x
  let atan x = atan x
  let atan2 y x = atan2 y x

  (* 指数和对数 *)
  let exp x = exp x
  let log x = log x  (* 自然对数 *)
  let log10 x = log10 x  (* 以10为底的对数 *)

  (* 取整函数 *)
  let ceil x = ceil x
  let floor x = floor x
  let round x = 
    if x >= 0.0 then floor (x +. 0.5)
    else ceil (x -. 0.5)

  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* 绝对值 *)
  let abs x = if x < 0.0 then ~-.x else x

  (* 常数 *)
  let pi = 3.14159265358979323846
  let e = 2.71828182845904523536

  (* 角度转换 *)
  let deg_to_rad deg = deg *. pi /. 180.0
  let rad_to_deg rad = rad *. 180.0 /. pi

  (* 阶乘函数 *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* 双曲函数 *)
  let sinh x = (exp x -. exp (~-.x)) /. 2.0
  let cosh x = (exp x +. exp (~-.x)) /. 2.0
  let tanh x = sinh x /. cosh x
end