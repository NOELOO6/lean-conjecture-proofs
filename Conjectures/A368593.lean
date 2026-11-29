/-
Parity of Hanna’s power series

At precisely which indices does the recursively defined series have an odd coefficient?

Paul D. Hanna conjectured in 2024 that the odd terms occur precisely at indices 2ᵏ−1,
starting with 0, 1, 3, 7 and 15. The proof reduces the defining equations modulo 2 to A =
1 + x A². In characteristic two, squaring doubles every exponent. Comparing coefficients
now determines the parity at every index.

The second file constructs an integral generating series by iterating three polynomial
equations. Each iteration fixes one additional coefficient. A368593.series_equation
verifies Hanna’s defining equations for the constructed series, and
A368593.parity_of_series gives its unconditional parity theorem. The universal parity
result also applies to every integral series satisfying the original equations.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A368593.md
-/

import Mathlib.RingTheory.PowerSeries.Expand
import Mathlib.RingTheory.PowerSeries.NoZeroDivisors
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-! Hanna's parity conjecture follows by reducing the defining equations
over the integers to A = 1 + X A² over the field with two elements.
The integral defining equations follow the proposed LeftToSolve formalization
by @Volkopat, https://github.com/lefttosolve2/open-math-agents/pull/18703. -/

namespace A368593

/-- Substitution `x ↦ -x` on formal power series `A(x) ∈ ℤ[[x]]`. -/
noncomputable def negArg (A : PowerSeries ℤ) : PowerSeries ℤ :=
  PowerSeries.mk fun n => (-1 : ℤ) ^ n * PowerSeries.coeff n A

/-- Defining functional equation of OEIS A368593:
`A(x) = 1 + x * (A(x)^2 - A(-x)^2) / 2 + x * sqrt((A(x)^4 + A(-x)^4) / 2)`,
expressed integrally via `S(x) = sqrt((A(x)^4 + A(-x)^4) / 2)` with `S(0) = 1`. -/
def IsA368593 (A : PowerSeries ℤ) : Prop :=
  ∃ S : PowerSeries ℤ,
    PowerSeries.coeff 0 S = 1 ∧
    2 * S ^ 2 = A ^ 4 + negArg A ^ 4 ∧
    2 * A = 2 + PowerSeries.X * (A ^ 2 - negArg A ^ 2) + 2 * PowerSeries.X * S

open PowerSeries
open scoped PowerSeries

private noncomputable def oddPart (A : ℤ⟦X⟧) : ℤ⟦X⟧ :=
  mk fun n => if Even n then 0 else coeff n A

private theorem neg_eq (A : ℤ⟦X⟧) : negArg A = A-2*oddPart A := by
  rw [two_mul]
  ext n
  simp only [negArg, coeff_mk, map_sub, map_add, oddPart]
  rcases Nat.even_or_odd n with h | h
  · simp [h,h.neg_one_pow]
  · simp [Nat.not_even_iff_odd.mpr h,h.neg_one_pow]

private abbrev reduce₂ := PowerSeries.map (Int.castRingHom (ZMod 2))

private theorem in_char_two {A : ℤ⟦X⟧} (ha : IsA368593 A) :
    reduce₂ A = 1 + X * (reduce₂ A)^2 := by
  obtain ⟨S, _, hs, ha⟩ := ha
  rw [neg_eq] at hs ha
  let O := oddPart A
  have two_ne : (2 : ℤ⟦X⟧) ≠ 0 := by
    intro h
    have h' := congrArg (constantCoeff (R := ℤ)) h
    norm_num [map_ofNat] at h'
  have sq : S^2 = A^4 + 2*(-2*A^3*O+6*A^2*O^2-8*A*O^3+4*O^4) := by
    apply mul_left_cancel₀ two_ne
    dsimp only [O]
    linear_combination hs
  have eqA : A = 1 + 2*X*O*(A-O) + X*S := by
    apply mul_left_cancel₀ two_ne
    dsimp only [O]
    linear_combination ha
  have hz : (2 : (ZMod 2)⟦X⟧) = 0 := by
    rw [← map_ofNat (C (R := ZMod 2)) 2, show (2 : ZMod 2) = 0 by decide, map_zero]
  have hsq := congrArg reduce₂ sq
  have hA := congrArg reduce₂ eqA
  simp only [map_pow,map_add,map_mul,map_ofNat,map_one,hz, zero_mul, add_zero,
    map_X] at hsq hA
  have hS : reduce₂ S = (reduce₂ A)^2 := by
    have h₁ : reduce₂ S ^ 2 = ((reduce₂ A)^2)^2 := by simpa [← pow_mul] using hsq
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp h₁ with e | e
    · exact e
    · linear_combination e - ((reduce₂ A)^2)*hz
  calc
    reduce₂ A = 1+X*reduce₂ S := hA
    _ = _ := by rw [hS]

private theorem square_expand (f : (ZMod 2)⟦X⟧) :
    f^2 = expand 2 (by decide) f := by
  have h := MvPowerSeries.map_frobenius_expand (R := ZMod 2) (f := f) 2 (by decide)
  rw [ZMod.frobenius_zmod, MvPowerSeries.map_id] at h
  exact h.symm

private theorem support {f : (ZMod 2)⟦X⟧} (hf : f = 1+X*f^2) (n : ℕ) :
    coeff n f = 1 ↔ ∃ k : ℕ, n+1 = 2^k := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero =>
      have h₀ := congrArg (constantCoeff (R := ZMod 2)) hf
      simp at h₀
      simp [coeff_zero_eq_constantCoeff_apply,h₀]
      exact ⟨0,rfl⟩
    | succ m =>
      have h₁ := congrArg (coeff (R := ZMod 2) (m+1)) hf
      simp only [map_add,coeff_one,Nat.succ_ne_zero,↓reduceIte,zero_add,
        coeff_succ_X_mul,square_expand] at h₁
      rcases Nat.even_or_odd m with ⟨j,hj⟩ | ⟨j,hj⟩
      · rw [show m=2*j by omega, coeff_expand_mul] at h₁
        rw [show m=2*j by omega, h₁, ih j (by omega)]
        constructor
        · rintro ⟨k,hk⟩
          exact ⟨k+1,by rw [pow_succ,← hk]; omega⟩
        · rintro ⟨k,hk⟩
          cases k with
          | zero => simp at hk
          | succ k =>
            rw [pow_succ] at hk
            exact ⟨k,by omega⟩
      · rw [coeff_expand_of_not_dvd _ _ _ (by omega)] at h₁
        rw [h₁]
        constructor
        · intro h; exact False.elim (zero_ne_one h)
        · rintro ⟨k,hk⟩
          cases k with
          | zero => simp at hk
          | succ k => rw [pow_succ] at hk; omega

theorem parity {A : ℤ⟦X⟧} (ha : IsA368593 A) (n : ℕ) :
    coeff n A % 2 = 1 ↔ ∃ k : ℕ, n = 2^k-1 := by
  have h := support (in_char_two ha) n
  rw [reduce₂,coeff_map] at h
  have cast_iff (z : ℤ) : z % 2 = 1 ↔ (z : ZMod 2) = 1 := by
    rw [ZMod.intCast_eq_one_iff_odd, Int.odd_iff]
  rw [cast_iff]
  apply h.trans
  apply exists_congr
  intro k
  have := Nat.two_pow_pos k
  omega

#print axioms parity

end A368593
