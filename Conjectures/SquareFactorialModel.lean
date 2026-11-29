import Conjectures.SquareFactorialValuation

/-!
Adapted from RoaringRagnar's Lean proof of the square-power factorial denominator formula
in LeftToSolve PR #91381 at revision ee47bc1f1c2544a736967c855269aa102d1bd958.
The proof credits the family argument in PR #89825. Apache License 2.0, copyright 2026
Guillaume Baud and the Left to Solve contributors. This edition divides the prerequisite
into modules and retains the lemmas needed for the prime-row corollaries.
-/

/-! The power-sum model follows the formalization of A202367 by @max-otc, revision fc87227f81e05518c0cd94210471a53c7780adc5. -/

namespace Conjectures.SquareFactorialModel

/-- Polynomial with value sum_{i=0}^{n-1} i^k at n (valid for k ≥ 1), from Bernoulli numbers. -/
noncomputable def powSumPoly (k : ℕ) : Polynomial ℚ :=
  ∑ i ∈ Finset.range (k + 1),
    Polynomial.C (bernoulli i * ((k + 1).choose i : ℚ) / ((k : ℚ) + 1)) * Polynomial.X ^ (k + 1 - i)

/-- Polynomial with value sum_{i=1}^{n} i^k at n (valid for k ≥ 1). -/
noncomputable def powSumPoly1 (k : ℕ) : Polynomial ℚ := (powSumPoly k).comp (Polynomial.X + 1)

/-- The operator P ↦ (n ↦ sum_{i=1}^n i^2 P(i)) on polynomials; exponents k+2 are at least 2. -/
noncomputable def sumOp (P : Polynomial ℚ) : Polynomial ℚ :=
  ∑ k ∈ P.support, Polynomial.C (P.coeff k) * powSumPoly1 (k + 2)

/-- qpoly m is Q^(2)_m. -/
noncomputable def qpoly : ℕ → Polynomial ℚ
  | 0 => 1
  | m + 1 => sumOp (qpoly m)

open Finset

private lemma eval_powSumPoly1 (k n : ℕ) (hk : 0 < k) :
    (powSumPoly1 k).eval (n : ℚ) = ∑ i ∈ Icc 1 n, (i : ℚ)^k := by
  rw [powSumPoly1, Polynomial.eval_comp]
  simp only [Polynomial.eval_add, Polynomial.eval_X, Polynomial.eval_one]
  have hset : Icc 1 n = (range (n+1)).erase 0 := by
    ext i
    simp only [mem_Icc,mem_erase,mem_range]
    omega
  have hs := Finset.sum_erase_add (range (n+1)) (fun i : ℕ => (i : ℚ)^k)
    (mem_range.mpr (by omega : 0<n+1))
  simp only [Nat.cast_zero,zero_pow hk.ne',add_zero] at hs
  rw [hset,hs]
  rw [sum_range_pow]
  simp only [powSumPoly,Polynomial.eval_finsetSum,Polynomial.eval_mul,Polynomial.eval_C,Polynomial.eval_pow,Polynomial.eval_X,
    Nat.cast_add,Nat.cast_one]
  apply Finset.sum_congr rfl
  intro i hi
  ring

lemma qpoly_eval (m n : ℕ) :
    (qpoly (m+1)).eval (n : ℚ) = ∑ i ∈ Icc 1 n, (i : ℚ)^2 * (qpoly m).eval (i : ℚ) := by
  rw [qpoly,sumOp]
  simp only [Polynomial.eval_finsetSum, Polynomial.eval_mul, Polynomial.eval_C]
  have he : (∑ k ∈ (qpoly m).support, (qpoly m).coeff k * (powSumPoly1 (k+2)).eval (n : ℚ)) =
      ∑ k ∈ (qpoly m).support, (qpoly m).coeff k * ∑ i ∈ Icc 1 n, (i : ℚ)^(k+2) := by
    apply Finset.sum_congr rfl
    intro k hk
    rw [eval_powSumPoly1 (k+2) n (by omega)]
  rw [he]
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  conv_rhs => rw [←(qpoly m).sum_C_mul_X_pow_eq]
  simp only [Polynomial.sum,Polynomial.eval_finsetSum,Polynomial.eval_mul,Polynomial.eval_C,
    Polynomial.eval_pow,Polynomial.eval_X,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k hk
  rw [pow_add]
  ring


end Conjectures.SquareFactorialModel
