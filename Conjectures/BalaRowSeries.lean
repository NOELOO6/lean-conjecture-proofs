import Conjectures.BalaRows
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.Tactic.LinearCombination

/-! # Formal series behind Bala's two polynomial tables

In the q-adic topology the kth term of the series vanishes to order at
least k. Shifting the sum once recovers the row recursion without division.
The first array uses spacing one, the second spacing two.
-/

namespace Conjectures.Bala
open Finset PowerSeries Filter
open scoped PowerSeries PowerSeries.WithPiTopology Topology
noncomputable section

def base : ℤ⟦X⟧ := 1+X

def factors (d k : ℕ) : ℤ⟦X⟧ := ∏ i ∈ range k, (1-base^(d*i+1))
def term (d m k : ℕ) := base^(m*k)*factors d k
def T (d m : ℕ) : ℤ⟦X⟧ := ∑' k : ℕ,term d m k

theorem order_factors (d k : ℕ) : (k:ℕ∞)≤(factors d k).order := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h : (1:ℕ∞)≤(1-base^(d*k+1)).order :=
      one_le_order_iff_constCoeff_eq_zero.mpr (by simp [base])
    rw [show factors d (k+1)=factors d k*(1-base^(d*k+1)) from prod_range_succ ..]
    exact (add_le_add ih h).trans (le_order_mul ..)

theorem sum_terms (d m : ℕ) : Summable (term d m) := by
  apply WithPiTopology.summable_of_tendsto_order_atTop_nhds_top
  apply ENat.tendsto_nhds_top_iff_natCast_lt.mpr
  intro k
  filter_upwards [eventually_gt_atTop k] with l hl
  apply lt_of_lt_of_le (show (k:ℕ∞)<l by exact_mod_cast hl)
  exact ((order_factors d l).trans (le_add_self)).trans (le_order_mul ..)

private theorem term_step (d m k : ℕ) :
    term d m (k+1)=base^m*term d m k-base^(m+1)*term d (m+d) k := by
  simp only [term,show factors d (k+1)=factors d k*(1-base^(d*k+1)) from prod_range_succ ..,
    Nat.mul_succ,Nat.add_mul,pow_add,pow_one]
  ring

/-- A single shift of the summation index yields the identity for either spacing. -/
theorem series_step (d m : ℕ) :
    base^(m+1)*T d (m+d) = 1+(base^m-1)*T d m := by
  have ht := (sum_terms d m).tsum_eq_zero_add
  have hs : (∑' k,term d m (k+1))=base^m*T d m-base^(m+1)*T d (m+d) := by
    simp_rw [term_step d m]
    rw [((sum_terms d m).mul_left _).tsum_sub ((sum_terms d (m+d)).mul_left _),
      (sum_terms d m).tsum_mul_left,(sum_terms d (m+d)).tsum_mul_left]
    rfl
  have ht' : T d m = 1+(base^m*T d m-base^(m+1)*T d (m+d)) := by
    rw [hs] at ht
    simpa only [T,term,factors,mul_zero,pow_zero,range_zero,prod_empty,mul_one] using ht
  linear_combination ht'

/-- For n≥1 the normalized formal series is exactly the finite polynomial
specified by the coefficient table and the author's product formula. -/
theorem normalized (d : ℕ) {n : ℕ} (hn : 0<n) :
    base^(height d n)*T d (d*n) = finiteRow d base n := by
  rw [finite_eq_row]
  induction n with
  | zero => omega
  | succ n ih =>
    rcases n with _ | n
    · simpa [height,row] using series_step d 0
    · rw [row,height_succ,pow_add,mul_assoc,show d*(n+1+1)=d*(n+1)+d by ring,series_step]
      have ht := ih (by omega)
      linear_combination (base^(d*(n+1))-1)*ht

#print axioms normalized
end
end Conjectures.Bala
