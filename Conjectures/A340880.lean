import Conjectures.BalaRowSeries

/-! # Eventual periodicity of the A340880 row polynomials

We use the finite formula in Peter Bala's entry, also used by its Maple
program. The normalized series in the comments gives the same row.
The exponent in the title instead puts the triangular number on k.
-/

namespace A340880
open Finset
open Conjectures.Bala
noncomputable section
open scoped PowerSeries PowerSeries.WithPiTopology Topology

def R (q : ℤ) (n : ℕ) : ℤ :=
  ∑ k ∈ range n, (1+q)^(k*(k+1)/2)*∏ j ∈ Ico (k+1) n, ((1+q)^j-1)

theorem finite_formula (q : ℤ) (n : ℕ) : R q n=row 1 (1+q) n := by
  rw [← finite_eq_row]
  simp [R,finiteRow,height_one]

theorem conjecture (q N : ℤ) (hN : N≠0) :
    ∃ B P : ℕ, 0<B ∧ 0<P ∧ ∀ n≥B, R q (n+P) ≡ R q n [ZMOD N] := by
  obtain ⟨B,P,hP,h⟩ := eventually_periodic 1 q N.natAbs (Int.natAbs_pos.mpr hN)
  refine ⟨max 1 B,P,by omega,hP,?_⟩
  intro n hn
  rw [finite_formula,finite_formula,← Int.modEq_natAbs]
  exact h n (by omega)

/-- Coefficientwise identity with the formal power series from the comments. -/
theorem series_formula {n : ℕ} (hn : 0<n) :
    base^(n*(n+1)/2)*T 1 n =
      ∑ k ∈ range n, base^(k*(k+1)/2)*∏ j ∈ Ico (k+1) n,(base^j-1) := by
  simpa [finiteRow,height_one] using normalized 1 hn

/-- The series printed in the title has linear coefficient −1 already in
row one, whereas the listed first row is the constant polynomial 1. -/
theorem title_first_row :
    PowerSeries.coeff 1 (∑' k : ℕ, base^(k+k*(k+1)/2)*factors 1 k) = -1 := by
  let u (k : ℕ) := base^(k+k*(k+1)/2)*factors 1 k
  have ho (k : ℕ) : (k:ℕ∞) ≤ (u k).order :=
    ((order_factors 1 k).trans le_add_self).trans (PowerSeries.le_order_mul ..)
  have hu : Summable u := by
    apply PowerSeries.WithPiTopology.summable_of_tendsto_order_atTop_nhds_top
    apply ENat.tendsto_nhds_top_iff_natCast_lt.mpr
    intro k
    filter_upwards [Filter.eventually_gt_atTop k] with l hl
    exact lt_of_lt_of_le (show (k:ℕ∞)<l by exact_mod_cast hl) (ho l)
  change PowerSeries.coeff 1 (∑' k, u k) = -1
  rw [← (((PowerSeries.WithPiTopology.hasSum_iff_hasSum_coeff ℤ).mp hu.hasSum) 1).tsum_eq]
  rw [tsum_eq_single 1]
  · have h : u 1 = -(base^2*PowerSeries.X) := by
      simp [u,factors,base]
    rw [h,map_neg,PowerSeries.coeff_succ_mul_X]
    simp [base]
  · intro k hk
    rcases k with _ | k
    · simp [u,factors]
    · apply PowerSeries.coeff_of_lt_order
      exact lt_of_lt_of_le (by exact_mod_cast (show 1<k+1 by omega)) (ho (k+1))

#print axioms title_first_row
#print axioms conjecture
#print axioms series_formula
end
end A340880
