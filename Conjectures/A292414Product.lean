import Conjectures.A292414
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.Topology.Algebra.InfiniteSum.NatInt

/-! # The literal infinite product defining A292414 -/

namespace A292414
open PowerSeries Filter Finset
open scoped PowerSeries PowerSeries.WithPiTopology Topology Asymptotics
noncomputable section

/-- The formal generating product for the fixed parameter n. -/
def infiniteProduct (n : ℕ) : ℕ⟦X⟧ := ∏' i : ℕ, (1+C (2^n:ℕ)*X^(i+1))

theorem multipliable (n : ℕ) : Multipliable (fun i : ℕ => (1+C (2^n:ℕ)*X^(i+1) : ℕ⟦X⟧)) := by
  apply WithPiTopology.multipliable_one_add_of_tendsto_order_atTop_nhds_top
  apply ENat.tendsto_nhds_top_iff_natCast_lt.mpr
  intro b
  filter_upwards [eventually_ge_atTop b] with i hi
  have h : (b:ℕ∞)<(i+1:ℕ) := by exact_mod_cast (Nat.lt_succ_of_le hi)
  apply lt_of_lt_of_le h
  calc
    ((i+1:ℕ):ℕ∞) = order ((X:ℕ⟦X⟧)^(i+1)) := (order_X_pow _).symm
    _ ≤ order (C (2^n:ℕ)) + order ((X:ℕ⟦X⟧)^(i+1)) := le_add_self
    _ ≤ _ := le_order_mul _ _

theorem coeff_infinite_product (n : ℕ) : coeff n (infiniteProduct n)=a n := by
  have h := (multipliable n).hasProd.tendsto_prod_nat
  have hc := (WithPiTopology.continuous_coeff ℕ n).continuousAt.tendsto.comp h
  have he : Tendsto (fun N => coeff n (product n N)) atTop (𝓝 (a n)) :=
    tendsto_const_nhds.congr' (by
      filter_upwards [eventually_ge_atTop n] with N hN using (stabilizes n N hN).symm)
  exact tendsto_nhds_unique hc he

/-- Kotesovec’s conjecture expressed directly in terms of the original infinite product. -/
theorem infinite_product_asymptotic :
    (fun n : ℕ => Real.log ((coeff n (infiniteProduct n) : ℕ) : ℝ)) ~[atTop]
      (fun n : ℕ => Real.sqrt 2*Real.log 2*(n:ℝ)^(3/2:ℝ)) := by
  simpa only [coeff_infinite_product] using asymptotic

#print axioms coeff_infinite_product
#print axioms infinite_product_asymptotic
end
end A292414
