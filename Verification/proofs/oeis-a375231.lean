import OMAStatements.S_oeis_a375231
import Mathlib

/-! The even-index counterexample also applies to the displayed sequence values. -/
open OMA.S_oeis_a375231 in
theorem OMA.disproof : ¬ (type_of% @OMA.S_oeis_a375231.main) := by
  intro h
  have entries (i j : Fin 2) : checker 2 i j = 1 := by
    fin_cases i <;> fin_cases j <;> decide
  have bad := h 2
  norm_num [Matrix.permanent, entries, Fintype.card_perm, Nat.factorial, show a 2 = 3 by decide] at bad
