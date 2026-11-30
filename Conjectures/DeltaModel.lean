import Mathlib

/-! Problem and definitions from MathOverflow 403711, translated by Aryan-Poonacha
in LeftToSolve PR #118525. -/

namespace Conjectures.ExcedanceDelta

open scoped BigOperators

noncomputable def weight (j : ℕ) : Polynomial ℝ :=
  let t : ℝ := j
  Polynomial.C (t * (t + 1) / 2) * Polynomial.X +
    Polynomial.C ((t + 1) * (t + 2) / 2)

noncomputable def row : ℕ → ℕ → Polynomial ℝ
  | 0, _ => 1
  | n + 1, h => ∑ j ∈ Finset.range (h + 1), weight j * row n (j + 1)

noncomputable def T (n k : ℕ) : ℝ := (row n 0).coeff (n - k)

end Conjectures.ExcedanceDelta
