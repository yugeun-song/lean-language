namespace LeanLanguage.Proofs

def lengthFrom : List α → Nat → Nat
  | [], count => count
  | _ :: rest, count => lengthFrom rest count + 1

theorem lengthFrom_eq_add_length (items : List α) (count : Nat) :
    lengthFrom items count = count + items.length := by
  induction items with
  | nil => rfl
  | cons _ _ ih => simp only [lengthFrom, ih, List.length_cons, Nat.add_succ]

end LeanLanguage.Proofs
