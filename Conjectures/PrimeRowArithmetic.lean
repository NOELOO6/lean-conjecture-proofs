import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Prime rows of generalized binomial triangles

A factorial with superadditive prime valuations gives integral binomial
quotients. If a prime first divides the factorial at index d, every interior
entry in row d is a multiple of this prime. The endpoints contribute 2 to
the row sum. For the square-power factorial the first occurrence is at index (p−1)/2.
-/

namespace Conjectures.PrimeRow
open Finset

def quotient (D : ℕ → ℕ) (n k : ℕ) : ℚ :=
  (D n : ℚ) / ((D k : ℚ) * (D (n-k) : ℚ))

theorem interior_multiple (D : ℕ → ℕ) (hnz : ∀ n, D n ≠ 0)
    (hadd : ∀ q : ℕ, q.Prime → ∀ a b,
      (D a).factorization q + (D b).factorization q ≤ (D (a+b)).factorization q)
    {p d : ℕ} (hp : p.Prime) (hd : 0 < (D d).factorization p)
    (hsmall : ∀ k < d, (D k).factorization p = 0)
    {k : ℕ} (hk : 0 < k) (hkd : k < d) :
    ∃ t : ℤ, quotient D d k = (p : ℚ) * t := by
  let b := d-k
  have hb : b < d := by dsimp [b]; omega
  have htotal : k+b = d := by dsimp [b]; omega
  have hden : D k * D b ≠ 0 := mul_ne_zero (hnz _) (hnz _)
  have hdiv : p*(D k * D b) ∣ D d := by
    apply (Nat.factorization_le_iff_dvd (mul_ne_zero hp.ne_zero hden) (hnz _)).mp
    intro q
    rw [Nat.factorization_mul hp.ne_zero hden, Nat.factorization_mul (hnz _) (hnz _)]
    simp only [Finsupp.coe_add, Pi.add_apply]
    by_cases heq : q = p
    · subst q
      simpa [hsmall k hkd, hsmall b hb, hp.factorization_self] using (show 1 ≤ (D d).factorization p from hd)
    · by_cases hq : q.Prime
      · simpa [hp.factorization, Finsupp.single_eq_of_ne heq, htotal] using hadd q hq k b
      · simp [Nat.factorization_eq_zero_of_not_prime _ hq]
  obtain ⟨t, ht⟩ := hdiv
  refine ⟨(t : ℤ), ?_⟩
  unfold quotient
  change (D d : ℚ) / ((D k : ℚ) * (D b : ℚ)) = _
  apply (div_eq_iff (by exact_mod_cast hden)).mpr
  simpa only [Nat.cast_mul, Int.cast_natCast] using
    (show (D d : ℚ) = (p:ℚ) * (t : ℚ) * ((D k : ℚ) * (D b : ℚ)) by
      have e : D d = p*t*(D k * D b) := by rw [ht]; ring
      exact_mod_cast e)

theorem endpoints (D : ℕ → ℕ) (hz : D 0 = 1) (hnz : ∀ n, D n ≠ 0) (d : ℕ) :
    quotient D d 0 = 1 ∧ quotient D d d = 1 := by
  simp [quotient, hz, hnz]

theorem sum_congruent {E : ℕ → ℚ} {d p : ℕ} (hd : 0 < d)
    (h0 : E 0 = 1) (he : E d = 1)
    (hm : ∀ k, 0 < k → k < d → ∃ t : ℤ, E k = (p : ℚ) * t) :
    ∃ t : ℤ, (∑ j ∈ range (d+1), E j) = 2 + (p : ℚ)*t := by
  obtain ⟨r,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hd.ne'
  have hterm (k : ℕ) : ∃ t : ℤ, k < r → E (k+1) = (p : ℚ)*t := by
    by_cases h : k < r
    · obtain ⟨t,ht⟩ := hm (k+1) (by omega) (by omega)
      exact ⟨t, fun _ => ht⟩
    · exact ⟨0, fun hk => False.elim (h hk)⟩
  choose t ht using hterm
  refine ⟨∑ k ∈ range r, t k, ?_⟩
  rw [sum_range_succ, he, sum_range_succ', h0]
  push_cast
  rw [mul_sum]
  have hs : (∑ k ∈ range r, E (k+1)) = ∑ k ∈ range r, (p : ℚ)*(t k : ℚ) :=
    sum_congr rfl fun k hk => ht k (mem_range.mp hk)
  linarith

end Conjectures.PrimeRow
