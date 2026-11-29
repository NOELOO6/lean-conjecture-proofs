module

public import Conjectures.RiordanCoordination
public import Mathlib.RingTheory.Polynomial.Pochhammer

/-! # Mittag-Leffler polynomials at nonnegative integers

The same binomial expansion evaluates the polynomial and gives its
exponential generating function at every nonnegative integer argument.
The factor from differentiating a coefficient exchanges the row index
with the argument.
-/

@[expose] public section
namespace Conjectures.Schulte
open Finset Polynomial
noncomputable section

def M (n : ℕ) : ℚ[X] :=
  if n = 0 then 1 else
    ∑ k ∈ Icc 1 n,
      C (((n - 1).factorial * k * 2 ^ k * n.choose k : ℕ) / (k.factorial : ℚ)) * descPochhammer ℚ k

theorem shift_Icc {R : Type*} [AddCommMonoid R] (a n : ℕ) (f : ℕ → R) :
    ∑ j∈Icc a (a+n),f j=∑ j∈range (n+1),f (a+j) := by
  have t : Icc a (a+n)=Ico a (a+n+1) := by ext i; simp
  rw [t,sum_Ico_eq_sum_range,show a+n+1-a=n+1 by omega]

theorem eval_M (k m : ℕ) : (M (k+1)).eval (m:ℚ) =
    ∑ j∈range (k+1),(k.factorial:ℚ)*(j+1)*2^(j+1)*(k+1).choose (j+1)*m.choose (j+1) := by
  unfold M
  simp only [Nat.add_one_ne_zero,if_false,Nat.add_sub_cancel,eval_finsetSum]
  rw [show k+1=1+k by omega,shift_Icc,show 1+k=k+1 by omega]
  apply sum_congr rfl
  intro j _
  rw [eval_mul,eval_C,descPochhammer_eval_eq_descFactorial,Nat.descFactorial_eq_factorial_mul_choose]
  simp only [show 1+j=j+1 by omega,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,Nat.cast_add,Nat.cast_one]
  field_simp

theorem coeff_identity (k m : ℕ) : (M (k+1)).eval ((m+1:ℕ):ℚ)=
    k.factorial*((m+1:ℕ):ℚ)*PowerSeries.coeff (m+1) (H^(k+1)) := by
  rw [eval_M,coeff_positive,mul_sum]
  apply sum_congr rfl
  intro j _
  have h := congrArg (Nat.cast : ℕ → ℚ) (Nat.add_one_mul_choose_eq m j)
  push_cast at h ⊢
  linear_combination -(k.factorial:ℚ)*2^(j+1)*((k+1).choose (j+1):ℚ)*h

theorem sum_change_cutoff {R : Type*} [AddCommMonoid R] (a b : ℕ) (f : ℕ → R)
    (hf : ∀ j, a≤j ∨ b≤j → f j=0) :
    ∑ j∈range a,f j=∑ j∈range b,f j := by
  rcases le_total a b with h|h
  · exact sum_subset (range_mono h) fun j _ hj => hf j (Or.inl (by simpa using hj))
  · exact (sum_subset (range_mono h) fun j _ hj => hf j (Or.inr (by simpa using hj))).symm

theorem egf (n m : ℕ) : (M n).eval (m:ℚ)=n.factorial*PowerSeries.coeff n (H^m) := by
  cases n with
  | zero => simp [M,H,PowerSeries.coeff_zero_eq_constantCoeff,P,PowerSeries.invOneSubPow_val_succ_eq_mk_add_choose]
  | succ k =>
    rw [eval_M,coeff_positive,mul_sum]
    rw [sum_change_cutoff (k+1) m _ (by
      intro j hj
      rcases hj with h|h
      · simp [Nat.choose_eq_zero_of_lt (show k+1<j+1 by omega)]
      · simp [Nat.choose_eq_zero_of_lt (show m<j+1 by omega)])]
    apply sum_congr rfl
    intro j _
    have h := congrArg (Nat.cast : ℕ → ℚ) (Nat.add_one_mul_choose_eq k j)
    rw [Nat.factorial_succ]
    push_cast at h ⊢
    linear_combination -(k.factorial:ℚ)*2^(j+1)*(m.choose (j+1):ℚ)*h

theorem M_degree (k : ℕ) : (M (k+1)).natDegree ≤ k+1 := by
  unfold M
  rw [if_neg (by omega)]
  apply natDegree_sum_le_of_forall_le
  intro j hj
  exact (natDegree_C_mul_le _ _).trans ((descPochhammer_natDegree ℚ j).le.trans (mem_Icc.mp hj).2)

theorem M_zero (k : ℕ) : (M (k+1)).coeff 0=0 := by
  rw [coeff_zero_eq_eval_zero]
  simpa only [Nat.cast_zero,Nat.choose_zero_succ,mul_zero,sum_const_zero] using eval_M k 0

theorem eval_shift (k : ℕ) (x : ℚ) : (M (k+1)).eval x =
    (∑ i∈Icc 2 (k+2),(M (k+1)).coeff (i-1)*x^(i-2))*x := by
  rw [show k+2=2+k by omega,shift_Icc,sum_mul,eval_eq_sum_range' (n:=k+1+1) (by have := M_degree k; omega),sum_range_succ',M_zero]
  simp only [zero_mul,add_zero]
  apply sum_congr rfl
  intro j _
  rw [show 2+j-1=j+1 by omega,show 2+j-2=j by omega,pow_succ]
  ring

end
end Conjectures.Schulte
