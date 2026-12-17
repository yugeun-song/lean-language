#eval (fun x y z : Nat => x + y + z) 1 2 3

namespace LeanLanguage

def curriedLambdaFunc : Nat -> Nat -> Nat -> Nat -> Nat := fun w x y z : Nat => w * x * y * z

#eval curriedLambdaFunc 1 2 3 (4 + 5)

#eval ((((curriedLambdaFunc 1) 2) 3) (4 + 5))

end LeanLanguage
