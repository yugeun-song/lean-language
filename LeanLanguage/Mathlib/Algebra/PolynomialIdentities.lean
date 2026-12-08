module

import Mathlib.Tactic.Ring

namespace LeanLanguage.Algebra

theorem square_add {R : Type*} [CommSemiring R] (a b : R) :
    (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2 := by ring

end LeanLanguage.Algebra
