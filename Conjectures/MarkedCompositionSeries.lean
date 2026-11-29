module

public import Mathlib.RingTheory.PowerSeries.WellKnown
public import Mathlib.RingTheory.PowerSeries.Inverse
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Tactic

/-! # The generating series for marked compositions

A weakly increasing word of length d on j>0 letters is a multiset.
There are choose(d+j−1,j−1) possibilities. Removing the first part
gives the recursion used in OEIS A261781. Binomial inclusion-exclusion
requires every letter of the specified alphabet to occur.
-/
@[expose] public section
namespace Conjectures.MarkedComposition
open Finset PowerSeries
open scoped PowerSeries
noncomputable section

def marks (j d : ℕ) : ℕ :=
  if j=0 then (if d=0 then 1 else 0) else (j-1+d).choose (j-1)

def unrestricted (j : ℕ) : ℕ → ℕ
  | 0 => 1
  | n+1 => ∑ i : Fin (n+1),marks j (i.val+1)*unrestricted j (n-i.val)
termination_by n => n

def column (k n : ℕ) : ℤ :=
  ∑ j∈range (k+1),(-1:ℤ)^(k-j)*(k.choose j:ℤ)*unrestricted j n

def words (j : ℕ) : ℂ⟦X⟧ := (invOneSubPow ℂ j).val

theorem words_coeff (j d : ℕ) : coeff d (words j)=(marks j d:ℂ) := by
  cases j with
  | zero =>
    simp [words,marks,invOneSubPow_zero,coeff_one]
  | succ j =>
    simp [words,marks,invOneSubPow_val_succ_eq_mk_add_choose]

theorem words_const (j : ℕ) : constantCoeff (words j)=1 := by
  rw [←coeff_zero_eq_constantCoeff_apply,words_coeff]
  cases j <;> simp [marks]

def allSeries (j : ℕ) : ℂ⟦X⟧ := (2-words j)⁻¹

theorem renewal (j : ℕ) : (2-words j)*allSeries j=1 :=
  PowerSeries.mul_inv_cancel _ (by rw [map_sub,words_const,map_ofNat];norm_num)

theorem series_const (j : ℕ) : constantCoeff (allSeries j)=1 := by
  have h := congrArg constantCoeff (renewal j)
  simpa [show (2:ℂ⟦X⟧)=1+1 by norm_num,words_const] using h

theorem all_coeff (j n : ℕ) : coeff n (allSeries j)=(unrestricted j n:ℂ) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero => simpa [unrestricted] using series_const j
    | succ n =>
      have e : allSeries j=1+(words j-1)*allSeries j := by linear_combination renewal j
      have h := congrArg (coeff (n+1)) e
      simp only [map_add,coeff_one,show n+1≠0 by omega,if_false,zero_add,
        coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk] at h
      rw [sum_range_succ'] at h
      simp only [map_sub,words_coeff,coeff_one,if_pos rfl,show marks j 0=1 by
        cases j <;> simp [marks],Nat.cast_one,ite_true,sub_self,zero_mul,add_zero] at h
      rw [h,unrestricted,Nat.cast_sum,←Fin.sum_univ_eq_sum_range]
      apply sum_congr rfl
      intro i _
      have he := ih (n-i.val) (by omega)
      simp [show n+1-(i.val+1)=n-i.val by omega,he,coeff_one]

def Y : ℂ⟦X⟧ := 1-X

theorem rational_form (j : ℕ) : (2*Y^j-1)*allSeries j=Y^j := by
  have w : words j*Y^j=1 := by
    rw [words,Y,←invOneSubPow_inv_eq_one_sub_pow]
    exact (invOneSubPow ℂ j).val_inv
  linear_combination Y^j*(renewal j)+allSeries j*w

end
end Conjectures.MarkedComposition
