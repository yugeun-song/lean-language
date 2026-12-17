#eval do
  IO.println s!"{(12 + 5 : Nat)} vs {(12 + 5 : Float)}"
  IO.println ""
  IO.println s!"{(12 - 5 : Nat)} vs {(12 - 5 : Float)}"
  IO.println ""
  IO.println s!"{(12 * 5 : Nat)} vs {(12 * 5 : Float)}"
  IO.println ""
  IO.println s!"{(12 / 5 : Nat)} vs {(12 / 5 : Float)}"
  IO.println ""
  IO.println s!"{(12 ^ 2 : Nat)} vs {(12 ^ 2 : Float)}"
  IO.println ""
  IO.println (12 % 5 : Nat)
