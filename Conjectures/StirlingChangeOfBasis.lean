module

public import Mathlib.Combinatorics.Enumerative.Stirling
public import Mathlib.Algebra.Group.ForwardDiff
public import Mathlib.Data.Nat.Choose.Sum
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.Tactic

/-! # Signed Stirling coefficients and their inverse

The coefficients of the falling factorial polynomial are signed Stirling
numbers of the first kind. Taking finite differences at zero extracts
the coefficient of each binomial polynomial, yielding a triangular inverse.
-/

@[expose] public section
namespace Conjectures.StirlingMinors
open Finset Matrix Function
open scoped fwdDiff
noncomputable section

def signedFirst (r j : ℕ) : ℚ := (-1:ℚ)^(r+j)*r.stirlingFirst j
def diffWeight (h s : ℕ) : ℚ := (-1:ℚ)^(h-s)*h.choose s
def second (r h : ℕ) : ℚ := (∑ s∈range (h+1),diffWeight h s*(s:ℚ)^r)/h.factorial

theorem first_zero {r j : ℕ} (h : r<j) : signedFirst r j=0 := by
  simp [signedFirst,Nat.stirlingFirst_eq_zero_of_lt h]

theorem first_diag (r : ℕ) : signedFirst r r=1 := by simp [signedFirst,Nat.stirlingFirst_self,pow_add,← mul_pow]

theorem first_rec (r j : ℕ) : signedFirst (r+1) (j+1)=signedFirst r j-(r:ℚ)*signedFirst r (j+1) := by
  simp only [signedFirst,Nat.stirlingFirst_succ_succ,Nat.cast_add,Nat.cast_mul,
    show r+1+(j+1)=(r+j)+2 by omega,Nat.add_assoc r j 1,pow_succ,pow_add]
  ring

private theorem falling_step (x r : ℕ) :
    (x.descFactorial (r+1):ℚ)=((x:ℚ)-r)*(x.descFactorial r:ℚ) := by
  rw [Nat.descFactorial_succ,Nat.cast_mul]
  by_cases h : r≤x
  · rw [Nat.cast_sub h]
  · rw [Nat.descFactorial_eq_zero_iff_lt.mpr (lt_of_not_ge h)];simp

theorem evaluate_first (r x : ℕ) :
    (∑ j∈range (r+1),signedFirst r j*(x:ℚ)^j)=x.descFactorial r := by
  induction r with
  | zero => simp [signedFirst]
  | succ r ih =>
    rw [sum_range_succ']
    simp only [first_rec,pow_succ,sub_mul,sum_sub_distrib]
    have z : signedFirst (r+1) 0=0 := by simp [signedFirst]
    rw [z,zero_mul,add_zero,falling_step]
    have hsum : (∑ j∈range (r+1), signedFirst r j*(x:ℚ)^j*x)=x.descFactorial r*(x:ℚ) := by rw [← sum_mul,ih]
    have tail : (∑ j∈range (r+1),signedFirst r (j+1)*(x:ℚ)^(j+1))=
        (∑ j∈range (r+1),signedFirst r j*(x:ℚ)^j)-signedFirst r 0 := by
      have h := sum_range_succ' (fun j => signedFirst r j*(x:ℚ)^j) (r+1)
      rw [sum_range_succ,first_zero (by omega),zero_mul,add_zero,pow_zero,mul_one] at h
      linarith
    have zeroTerm : (r:ℚ)*signedFirst r 0=0 := by cases r <;> simp [signedFirst]
    have hz : (∑ j∈range (r+1), signedFirst r j*((x:ℚ)^j*x))=x.descFactorial r*(x:ℚ) := by simpa [mul_assoc] using hsum
    rw [hz]
    simp_rw [mul_assoc (r:ℚ),← pow_succ]
    rw [←mul_sum,tail,ih]
    linear_combination zeroTerm

theorem evaluate_first_range {r L : ℕ} (hr : r<L) (x : ℕ) :
    (∑ j∈range L,signedFirst r j*(x:ℚ)^j)=x.descFactorial r := by
  rw [←evaluate_first r x]
  apply (sum_subset (range_mono hr) (fun j _ hj => ?_)).symm
  rw [first_zero (by simpa using hj),zero_mul]

theorem difference_choose (r h : ℕ) :
    (∑ s∈range (h+1),diffWeight h s*(s.choose r:ℚ))=if h=r then 1 else 0 := by
  have e:=fwdDiff_iter_choose_zero r h
  rw [fwdDiff_iter_eq_sum_shift] at e
  simp only [nsmul_one,zero_add,zsmul_eq_mul] at e
  unfold diffWeight
  exact_mod_cast e

theorem second_zero {r h : ℕ} (hr : r<h) : second r h=0 := by
  have e := congrFun (fwdDiff_iter_pow_eq_zero_of_lt (R:=ℚ) hr) 0
  rw [fwdDiff_iter_eq_sum_shift] at e
  simp only [nsmul_one,zero_add,zsmul_eq_mul,Int.cast_mul,Int.cast_pow,Int.cast_neg,Int.cast_one,Int.cast_natCast,Pi.zero_apply] at e
  simp [second,diffWeight,e]

theorem orthogonal {r L : ℕ} (hr : r<L) (h : ℕ) :
    (∑ j∈range L,signedFirst r j*second j h)=if r=h then 1 else 0 := by
  let F : ℕ → ℕ → ℚ := fun j s => diffWeight h s*(signedFirst r j*(s:ℚ)^j)
  calc
    _ = (∑ j∈range L,∑ s∈range (h+1), F j s)/h.factorial := by
      rw [sum_div]
      apply sum_congr rfl
      intro j _
      rw [second,mul_div_assoc',mul_sum]
      congr 1
      apply sum_congr rfl
      intro s _;dsimp [F];ring
    _ = (∑ s∈range (h+1), diffWeight h s*(s.descFactorial r:ℚ))/h.factorial := by
      rw [sum_comm];congr 1;apply sum_congr rfl;intro s _
      dsimp [F];rw [←mul_sum,evaluate_first_range hr]
    _ = (r.factorial:ℚ)*(∑ s∈range (h+1),diffWeight h s*(s.choose r:ℚ))/h.factorial := by
      simp_rw [Nat.descFactorial_eq_factorial_mul_choose,Nat.cast_mul,mul_left_comm (diffWeight h _)]
      rw [mul_sum]
    _ = _ := by rw [difference_choose];by_cases hh : r=h <;> simp [hh,Ne.symm,eq_comm,Nat.factorial_ne_zero]

end
end Conjectures.StirlingMinors
