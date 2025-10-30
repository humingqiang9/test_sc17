(* Definición de un tipo algebraico en OCaml para representar formas geométricas *)
type forma = 
  | Circulo of float          (* radio *)
  | Rectangulo of float * float (* ancho * alto *)
  | Triangulo of float * float * float (* base * altura * lado adicional *)
  | Cuadrado of float         (* lado *)

(* Ejemplo de funciones que operan con el tipo forma *)
let area forma = 
  match forma with
  | Circulo r -> 3.14159 *. r *. r
  | Rectangulo (w, h) -> w *. h
  | Triangulo (b, h, _) -> 0.5 *. b *. h
  | Cuadrado s -> s *. s

let ejemplo_formas = [
  Circulo 5.0;
  Rectangulo (4.0, 6.0);
  Triangulo (3.0, 4.0, 5.0);
  Cuadrado 4.0
]