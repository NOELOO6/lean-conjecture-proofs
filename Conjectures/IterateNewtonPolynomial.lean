module

public import Conjectures.ExponentialIterationDifferences
public import Mathlib.RingTheory.Polynomial.Pochhammer

/-! # Newton interpolation of the actual functional iterates -/
@[expose] public section
namespace Conjectures.ExpIteration
open Finset PowerSeries
open scoped PowerSeries Polynomial
noncomputable section

def iterateExp : ℕ → ℚ⟦X⟧
  | 0 => X
  | t+1 => subst E (iterateExp t)

theorem iterate_act (t : ℕ) : iterateExp t=(act^t) X := by
  induction t with
  | zero => rfl
  | succ t ih => rw [iterateExp,ih,pow_succ',Module.End.mul_apply,act_eq]

theorem newton_sum (t : ℕ) : iterateExp t=∑ j∈range (t+1),t.choose j • difference j := by
  have h := LinearMap.congr_fun ((Commute.one_right delta).add_pow t) (X:ℚ⟦X⟧)
  rw [show delta+1=act by simp [delta]] at h
  simpa [iterate_act,difference,-nsmul_eq_mul] using h

def newton (j : ℕ) : ℚ[X] := Polynomial.C (1/(j.factorial:ℚ))*descPochhammer ℚ j

theorem newton_eval (t j : ℕ) : (newton j).eval (t:ℚ)=t.choose j := by
  rw [newton,Polynomial.eval_mul,Polynomial.eval_C,descPochhammer_eval_eq_descFactorial,Nat.descFactorial_eq_factorial_mul_choose]
  push_cast
  field_simp

def row (n : ℕ) : ℚ[X] := ∑ j∈range (n+1),
    Polynomial.C (coeff (n+1) (difference j))*newton j

theorem row_eval (n t : ℕ) : (row n).eval (t:ℚ)=coeff (n+1) (iterateExp t) := by
  have sm (a : ℕ) (f : ℚ⟦X⟧) : coeff (n+1) (a • f)=(a:ℚ)*coeff (n+1) f := by rw [map_nsmul,nsmul_eq_mul]
  rw [row,Polynomial.eval_finsetSum,newton_sum,map_sum]
  simp only [Polynomial.eval_mul,Polynomial.eval_C,newton_eval,sm]
  simp_rw [mul_comm (coeff (n+1) (difference _))]
  rcases le_total n t with h|h
  · apply sum_subset_zero_on_sdiff (range_mono (by omega : n+1≤t+1)) _ (fun _ _ => rfl)
    intro j hj
    have j' := mem_sdiff.mp hj
    have lt : n<j := by have := j'.2;simp only [mem_range] at this;omega
    rw [diff_low j (n+1) (by omega),mul_zero]
  · symm
    apply sum_subset_zero_on_sdiff (range_mono (by omega : t+1≤n+1)) _ (fun _ _ => rfl)
    intro j hj
    have j' := mem_sdiff.mp hj
    have lt : t<j := by have := j'.2;simp only [mem_range] at this;omega
    simp [Nat.choose_eq_zero_of_lt lt]

theorem newton_above (n j : ℕ) (h : j<n) : (newton j).coeff n=0 := by
  rw [newton,Polynomial.coeff_C_mul,Polynomial.coeff_eq_zero_of_natDegree_lt
    (by rw [descPochhammer_natDegree];exact h),mul_zero]

theorem newton_top (j : ℕ) : (newton j).coeff j=1/(j.factorial:ℚ) := by
  have h := (monic_descPochhammer ℚ j).coeff_natDegree
  rw [descPochhammer_natDegree] at h
  simp [newton,h]

theorem poch_second (j : ℕ) : (descPochhammer ℚ (j+1)).coeff j= -((j+1)*j:ℚ)/2 := by
  induction j with
  | zero => simp [descPochhammer_succ_right]
  | succ j ih =>
    have h := (monic_descPochhammer ℚ (j+1)).coeff_natDegree
    rw [descPochhammer_natDegree] at h
    rw [descPochhammer_succ_right ℚ (j+1),mul_sub,Polynomial.coeff_sub,Polynomial.coeff_mul_X,
      ←Polynomial.C_eq_natCast,Polynomial.coeff_mul_C,h,ih]
    push_cast;ring

theorem row_second (j : ℕ) : (row (j+1)).coeff j= -((j+1)/(3*2^(j+1)):ℚ)*(harmonic (j+1)-1) := by
  rw [row,sum_range_succ,sum_range_succ]
  simp only [Polynomial.coeff_add,Polynomial.finsetSum_coeff,Polynomial.coeff_C_mul]
  rw [sum_eq_zero (fun i hi => by rw [newton_above j i (mem_range.mp hi),mul_zero]),zero_add,
    diff_second,diff_leading,newton_top,newton,Polynomial.coeff_C_mul,poch_second]
  simp only [second,leading,Nat.factorial_succ]
  push_cast
  field_simp
  ring

end
end Conjectures.ExpIteration
