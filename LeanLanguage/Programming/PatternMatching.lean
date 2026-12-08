namespace LeanLanguage.Programming

inductive Shape where
  | square (side : Nat)
  | rectangle (width height : Nat)

def Shape.area : Shape → Nat
  | .square side => side * side
  | .rectangle width height => width * height

#eval (Shape.rectangle 3 4).area

example : (Shape.square 3).area = 9 :=
  rfl

end LeanLanguage.Programming
