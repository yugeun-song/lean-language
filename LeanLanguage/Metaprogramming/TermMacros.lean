import Lean

namespace LeanLanguage.Metaprogramming

local macro "twice " n:term:max : term => `($n + $n)

example : twice 21 = 42 :=
  rfl

end LeanLanguage.Metaprogramming
