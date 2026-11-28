import Conjectures.A357638
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Data.Finsupp.Multiset

/-! # Coefficients of the finite Euler products for the skew partition columns

For every available height, its geometric factor selects an arbitrary
multiplicity. Splitting a coefficient among those factors gives a finite
function whose value at h is the total weight of all columns of height h.
Division by the positive weight recovers their multiplicity.
-/

namespace A357638
open Conjectures.SkewPartition Finset PowerSeries
open scoped PowerSeries
noncomputable section

def geom (w : ℕ) : ℚ⟦X⟧ := PowerSeries.mk fun i => if w ∣ i then 1 else 0

private theorem total_by_height (s : Finset ℕ) (m : Multiset ℕ) (hs : ∀ h∈m,h∈s) :
    (∑ h ∈ s, m.count h * weight h)=tally m := by
  induction m using Multiset.induction with
  | empty => simp [tally]
  | cons a m ih =>
    have ha := hs a (by simp)
    have ht := ih fun h hh => hs h (by simp [hh])
    simp only [Multiset.count_cons,add_mul,sum_add_distrib]
    rw [ht]
    simp [tally,ite_mul,ha,add_comm]

private def loads (m : Multiset ℕ) : ℕ →₀ ℕ :=
  Finsupp.onFinset m.toFinset (fun h => m.count h * weight h) (by
    intro h hn
    by_contra hc
    have : h ∉ m := by simpa using hc
    simp [Multiset.count_eq_zero.mpr this] at hn)

private def unpack (f : ℕ →₀ ℕ) : ℕ →₀ ℕ :=
  Finsupp.onFinset f.support (fun h => f h/weight h) (by
    intro h hn
    by_contra hc
    simp [Finsupp.notMem_support_iff.mp hc] at hn)

private def choices (s : Finset ℕ) (j : ℕ) :=
  (finsuppAntidiag s j).filter (fun f => ∀ h∈s, weight h ∣ f h)

private theorem loads_apply (m : Multiset ℕ) (h : ℕ) : loads m h=m.count h*weight h := rfl
private theorem unpack_apply (f : ℕ →₀ ℕ) (h : ℕ) : unpack f h=f h/weight h := rfl

private def loadEquiv (s : Finset ℕ) (j : ℕ) (hs : ∀ h∈s,0<h)
    (cover : ∀ h, 0<h → weight h≤j → h∈s) : Heights j ≃ (choices s j) := by
  have inside (p : Heights j) : ∀ h∈p.val, h∈s := by
    intro h hh
    apply cover h (p.property.1 h hh)
    rw [← p.property.2]
    exact Multiset.le_sum_of_mem (Multiset.mem_map.mpr ⟨h,hh,rfl⟩)
  refine ⟨fun m => ⟨loads m,?_⟩,fun f => ⟨(unpack f.val).toMultiset,?_⟩,?_,?_⟩
  · rw [choices,mem_filter,mem_finsuppAntidiag]
    refine ⟨⟨?_,?_⟩,fun _ _ => dvd_mul_left ..⟩
    · exact (total_by_height s m.val (inside m)).trans m.property.2
    · intro h hh
      exact inside m h (Multiset.mem_toFinset.mp (Finsupp.support_onFinset_subset hh))
  · obtain ⟨hf,hd⟩ := mem_filter.mp f.property
    obtain ⟨hSum,hSub⟩ := mem_finsuppAntidiag.mp hf
    have inc : ∀ h∈(unpack f.val).toMultiset,h∈s := fun h hh =>
      hSub (Finsupp.support_onFinset_subset ((Finsupp.mem_toMultiset ..).mp hh))
    refine ⟨fun h hh => hs h (inc h hh),?_⟩
    rw [← total_by_height s _ inc]
    apply Eq.trans _ hSum
    apply sum_congr rfl
    intro h hh
    rw [Finsupp.count_toMultiset,unpack_apply,Nat.div_mul_cancel (hd h hh)]
  · intro m
    apply Subtype.ext
    ext h
    rw [Finsupp.count_toMultiset,unpack_apply,loads_apply]
    by_cases hh : h∈m.val
    · have h₁ := m.property.1 h hh
      have h₂ := height_bounds h
      exact Nat.mul_div_cancel _ (by omega)
    · simp [Multiset.count_eq_zero.mpr hh]
  · intro f
    apply Subtype.ext
    ext h
    change loads (unpack f.val).toMultiset h = f.val h
    rw [loads_apply,Finsupp.count_toMultiset,unpack_apply]
    apply Nat.div_mul_cancel
    obtain ⟨hf,hd⟩ := mem_filter.mp f.property
    by_cases hh : h∈s
    · exact hd h hh
    · have hz : h ∉ f.val.support := fun hc => hh ((mem_finsuppAntidiag.mp hf).2 hc)
      simp [Finsupp.notMem_support_iff.mp hz]

theorem finite_coeff (s : Finset ℕ) (j : ℕ) (hs : ∀ h∈s,0<h)
    (cover : ∀ h, 0<h → weight h≤j → h∈s) :
    coeff j (∏ h ∈ s, geom (weight h)) = (Nat.card (Colored j):ℚ) := by
  rw [coeff_prod,← Nat.card_congr (colored_equiv j),Nat.card_congr (loadEquiv s j hs cover),
    Nat.card_eq_fintype_card,Fintype.card_coe]
  simp only [geom,coeff_mk,prod_boole,choices,Finset.card_filter,Nat.cast_sum]
  apply sum_congr rfl
  intro i _
  split_ifs <;> simp

#print axioms finite_coeff
end
end A357638
