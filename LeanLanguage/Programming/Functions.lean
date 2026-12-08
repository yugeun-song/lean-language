namespace LeanLanguage.Programming

def double (n : Nat) : Nat :=
  n + n

def doubles (numbers : List Nat) : List Nat :=
  numbers.map fun n => double n

#check doubles

#eval doubles [1, 2, 3]

example : doubles [1, 2, 3] = [2, 4, 6] :=
  rfl

end LeanLanguage.Programming
