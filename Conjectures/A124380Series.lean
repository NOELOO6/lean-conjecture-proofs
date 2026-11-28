import Conjectures.A124380
import Mathlib.RingTheory.PowerSeries.PiTopology

/-! # The original infinite generating series for A124380 -/

namespace A124380
open PowerSeries Filter Finset
open scoped PowerSeries PowerSeries.WithPiTopology Topology Asymptotics
noncomputable section

def series : ℕ⟦X⟧ := ∑' j : ℕ, X^j * ∏ i ∈ range (j+1), (1+C i*X : ℕ⟦X⟧)

theorem summable : Summable summand := by
  apply WithPiTopology.summable_of_tendsto_order_atTop_nhds_top
  apply ENat.tendsto_nhds_top_iff_natCast_lt.mpr
  intro b
  filter_upwards [eventually_gt_atTop b] with k hk
  have h : (b:ℕ∞)<(k:ℕ∞) := by exact_mod_cast hk
  refine lt_of_lt_of_le h ?_
  rw [summand, ← order_X_pow (R := ℕ) k]
  exact le_trans le_self_add (le_order_mul _ _)

theorem coeff_series (n : ℕ) : coeff n series=a n := by
  have ht := summable.hasSum.tendsto_sum_nat
  have hc := (WithPiTopology.continuous_coeff ℕ n).continuousAt.tendsto.comp ht
  have he : Tendsto (fun N => coeff n (∑ j ∈ range N,summand j)) atTop (𝓝 (a n)) :=
    tendsto_const_nhds.congr' (by
      filter_upwards [eventually_ge_atTop (n+1)] with N hN using (stabilizes hN).symm)
  have eq : series=∑' j, summand j := by simp only [series,original_summand]
  rw [eq]
  exact tendsto_nhds_unique hc he

/-- Kotesovec's logarithmic asymptotic for the coefficients of the original infinite sum. -/
theorem series_asymptotic : (fun n : ℕ => Real.log ((coeff n series : ℕ):ℝ)) ~[atTop]
    (fun n : ℕ => n*Real.log n/2-n*(1+Real.log 2)/2) := by
  change (fun n : ℕ => Real.log ((coeff n series : ℕ):ℝ)) ~[atTop] mainTerm
  simpa only [coeff_series] using asymptotic

#print axioms series_asymptotic
end
end A124380
