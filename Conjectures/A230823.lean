module

public import Conjectures.SkewLayers
public import Conjectures.SkewOriginal
public import Conjectures.SkewFraction

/-! # A230823 · A continued fraction for modified skew Dyck paths

Between consecutive northeast steps the path travels monotonically along a
diagonal. A rise from its old height l to its next height k uses
max(0,k-l-1) northwest steps. The transfer polynomials for these choices
obey a second-difference identity. Raising and lowering operators show that
their boundary values are weighted ordinary Dyck moments. The down-step
weight at height h is 1+q+...+q^(h-1). Setting q=x and recording the number
of step pairs gives Gutkovskiy's continued fraction.

Source: https://oeis.org/A230823
-/
@[expose] public section
namespace Conjectures.Skew
open Finset PowerSeries
open scoped PowerSeries
noncomputable section

theorem weighted_words {R : Type*} [CommRing R] (q : R) (j k : ℕ) (hk : k ≤ 2*j) :
    ∑ w∈words j k,q^(w.count 2)=layer q j k := by
  induction j generalizing k with
  | zero =>
    have : k=0 := by omega
    subst k;simp [words,layer]
  | succ j ih =>
    rw [words,if_pos hk,sum_biUnion (blocks_disjoint j k),layer]
    apply sum_congr rfl; intro l hl
    rw [sum_image (fun _ _ _ _ e => (block_unique e).2),
      ← ih l (by have:=mem_range.mp hl;omega),Finset.sum_mul]
    apply sum_congr rfl;intro w _
    simp [block,List.count_cons,show k-(l+1)=k-l-1 by omega,pow_add,mul_comm]

theorem coeff_words (j r : ℕ) :
    coeff r (layer (X : Series) j 0)=((words j 0).filter (fun w => w.count 2=r)).card := by
  rw [← weighted_words (X:Series) j 0 (by omega),map_sum]
  simp only [coeff_X_pow,eq_comm (a:=r),Finset.sum_boole]

theorem gutkovskiy_fraction (n : ℕ) :
    (a n : ℚ)=coeff n ((Wd (n+1) 1)⁻¹) := by
  rw [← fraction_coeff,partialM,map_sum,count_partition,Nat.cast_sum]
  apply sum_congr rfl;intro j hj
  have h:=mem_range.mp hj
  rw [← moment_entry,← layer_entry (X:Series) j 0 (by omega),coeff_X_pow_mul',if_pos (by omega),
    coeff_words]
  rfl

end
end Conjectures.Skew

#print axioms Conjectures.Skew.gutkovskiy_fraction
