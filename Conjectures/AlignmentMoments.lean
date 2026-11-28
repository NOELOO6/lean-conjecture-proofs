import Conjectures.AlignmentCounts
import Mathlib.Algebra.Group.ForwardDiff
import Mathlib.Algebra.BigOperators.Intervals

/-! # The finite-difference functional for multiple alignments -/

namespace Conjectures.Alignment
open Finset
noncomputable section

def samples (r n m : ℕ) : ℤ := (m.choose r : ℤ)^n

def difference (f : ℕ → ℤ) (j : ℕ) : ℤ := (fwdDiff 1)^[j] f 0

def moment (J : ℕ) : (ℕ → ℤ) →ₗ[ℤ] ℤ where
  toFun f := ∑ j ∈ range (J+1), difference f j
  map_add' f g := by simp [difference,fwdDiff_iter_add,sum_add_distrib]
  map_smul' c f := by
    change (∑ j ∈ range (J+1), difference (c • f) j) = c • ∑ j ∈ range (J+1), difference f j
    rw [Finset.smul_sum]
    apply sum_congr rfl
    intro j _
    simp only [difference,fwdDiff_iter_const_smul,Pi.smul_apply]

theorem difference_eq_count (r n j : ℕ) :
    difference (samples r n) j = ((covers r n j).card : ℤ) := by
  rw [width_formula,difference,fwdDiff_iter_eq_sum_shift]
  simp only [mul_one,zero_add,smul_eq_mul,samples]
  rw [← sum_range_reflect (fun u : ℕ =>
    (j.choose u : ℤ)*((-1:ℤ)^u*((j-u).choose r : ℤ)^n)) (j+1)]
  apply sum_congr rfl
  intro u hu
  have h : u≤j := by simpa using hu
  simp only [Nat.add_sub_cancel,Nat.choose_symm h,Nat.sub_sub_self h]
  ring

theorem moment_samples (r n : ℕ) {J : ℕ} (hJ : r*n≤J) :
    moment J (samples r n) = (alignmentCount r n : ℤ) := by
  rw [← count_to hJ,Nat.cast_sum]
  change (∑ j ∈ range (J+1),difference (samples r n) j) = _
  exact sum_congr rfl (fun j _ => difference_eq_count r n j)

theorem moment_shift (J : ℕ) (f : ℕ → ℤ) :
    moment J (fun m => f (m+1)) =
      2*moment J f+difference f (J+1)-f 0 := by
  have ht : (fun m => f (m+1)) = f+fwdDiff 1 f := by ext m; simp [fwdDiff]
  rw [ht,map_add]
  change (∑ j ∈ range (J+1),difference f j) +
    (∑ j ∈ range (J+1),difference (fwdDiff 1 f) j) = _
  have h (j : ℕ) : difference (fwdDiff 1 f) j = difference f (j+1) :=
    congrFun (Function.iterate_succ_apply (fwdDiff 1) j f).symm 0
  simp only [h]
  have tel := sum_range_sub (difference f) (J+1)
  rw [sum_sub_distrib] at tel
  change _ - _ = _-f 0 at tel
  change _ = 2*(∑ j ∈ range (J+1),difference f j)+difference f (J+1)-f 0
  linarith

end
end Conjectures.Alignment
