import Conjectures.SkewPartitionProduct
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Topology.Instances.Rat

/-! # The Euler product for the column sums of A357638

Four consecutive column heights contribute one even part and three
versions of the preceding odd part. The finite products stabilize
coefficient by coefficient, giving the literal A298311 generating series.
-/

namespace A357638
open Conjectures.SkewPartition Finset PowerSeries Filter
open scoped PowerSeries PowerSeries.WithPiTopology Topology
noncomputable section

def factor (i : ℕ) : ℚ⟦X⟧ :=
  (1-X^(2*i+2))⁻¹ * ((1-X^(2*i+1))⁻¹)^3

private theorem geom_eq {w : ℕ} (hw : 0<w) : geom w=(1-(X:ℚ⟦X⟧)^w)⁻¹ := by
  apply (PowerSeries.eq_inv_iff_mul_eq_one (by simp [zero_pow hw.ne'])).mpr
  ext k
  rw [mul_sub,mul_one,map_sub,coeff_mul_X_pow',geom,coeff_mk,coeff_one]
  by_cases hk : w≤k
  · simp only [if_pos hk,coeff_mk,Nat.dvd_sub_iff_left hk (dvd_refl w),sub_self,if_neg (show k≠0 by omega)]
  · rw [if_neg hk,sub_zero]
    by_cases h0 : k=0
    · simp [h0]
    · have hnd : ¬ w∣k := fun h => hk (Nat.le_of_dvd (by omega) h)
      simp [h0,hnd]

private def block (i : ℕ) : Finset ℕ := {4*i+1,4*i+2,4*i+3,4*i+4}

private theorem block_product (i : ℕ) : (∏ h ∈ block i, geom (weight h)) = factor i := by
  have hw (r : ℕ) (hr : 0<r) (hr' : r≤4) :
      weight (4*i+r) = if r=4 then 2*i+2 else 2*i+1 := by
    unfold weight;split_ifs <;> omega
  simp [block,hw,geom_eq (by omega : 0<2*i+1),geom_eq (by omega : 0<2*i+2),factor]
  ring

theorem euler_product :
    HasProd factor (PowerSeries.mk (fun j => (Nat.card (Colored j) : ℚ))) := by
  rw [HasProd,WithPiTopology.tendsto_iff_coeff_tendsto]
  intro j
  apply tendsto_atTop_of_eventually_const (i₀:=range j)
  intro s hsj
  have hd : Set.PairwiseDisjoint (↑s) block := by
    intro i _ k _ hne
    change Disjoint (block i) (block k)
    rw [Finset.disjoint_left]
    intro h hi hk
    simp only [block,mem_insert,mem_singleton] at hi hk
    omega
  rw [coeff_mk]
  simp_rw [← block_product]
  rw [← prod_biUnion hd,finite_coeff]
  · intro h hh
    rcases mem_biUnion.mp hh with ⟨i,_,hi⟩
    simp only [block,mem_insert,mem_singleton] at hi
    omega
  · intro h hh hweight
    apply mem_biUnion.mpr
    refine ⟨(h-1)/4, hsj (mem_range.mpr ?_),?_⟩
    · dsimp [weight] at hweight
      split_ifs at hweight <;> omega
    · simp only [block,mem_insert,mem_singleton]
      omega

theorem column_sum_product (j : ℕ) :
    ((∑ n ∈ range (3*j+1), T n j) : ℚ)=coeff j (∏' i : ℕ,factor i) := by
  rw [euler_product.tprod_eq,coeff_mk,← column_sum]
  push_cast
  rfl

#print axioms euler_product
#print axioms column_sum_product
end
end A357638
