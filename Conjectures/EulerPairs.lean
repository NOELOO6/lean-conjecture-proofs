module

public import Conjectures.EulerInverseRows

/-! # Paired entries, integer columns, and paired row sums -/

@[expose] public section
namespace Conjectures.EulerTriangle
open Polynomial Finset Matrix
noncomputable section

theorem row_pair {n k : ℕ} (hk : k≤n) (h : n%2≠k%2) :
    (row (n+1)).coeff k= -(row n).coeff k := by
  rw [row,coeff_sub]
  cases k with
  | zero => simp
  | succ j =>
    rw [coeff_X_mul,coeff_parity n j (by omega),if_neg (by omega),zero_sub]

theorem even_column (n j : ℕ) : ∃ z : ℤ, (z:ℚ)=(row n).coeff (2*j) := by
  induction n with
  | zero =>
    exact integer_coeff (p:=row 0) (show (1:Poly)∈integerPolys from integerPolys.one_mem) _
  | succ n ih =>
    obtain ⟨a,ha⟩ := ih
    have h : ∃ b : ℤ, (b:ℚ)=(X*euler n).coeff (2*j) := by
      obtain ⟨m,hm⟩|⟨m,hm⟩ := Nat.even_or_odd n
      · rw [show n=2*m by omega]
        apply integer_coeff (integerPolys.mul_mem _ (even_integral m))
        exact ⟨X,by simp⟩
      · cases j with
        | zero => exact ⟨0,by simp⟩
        | succ j =>
          rw [show 2*(j+1)=2*j+1+1 by omega,coeff_X_mul,coeff_parity n (2*j+1) (by omega)]
          split
          · exact ⟨1,by norm_num⟩
          · exact ⟨0,by norm_num⟩
    obtain ⟨b,hb⟩ := h
    exact ⟨b-a,by rw [Int.cast_sub,ha,hb,row,coeff_sub]⟩

theorem euler_subdiagonal (n : ℕ) : (euler (n+1)).coeff n= -((n+1:ℕ):ℚ)/2 := by
  rw [euler,coeff_sub,coeff_X_pow,if_neg (by omega),coeff_C_mul,finsetSum_coeff]
  simp only [coeff_C_mul]
  rw [Finset.sum_eq_single (⟨n,by omega⟩ : Fin (n+1))]
  · simp [euler_top,Nat.choose_succ_self_right]; ring
  · intro j _ hj
    have h : j.val<n := by
      have := j.isLt
      have ne : j.val≠n := fun e => hj (Fin.ext e)
      omega
    rw [euler_coeff_bound _ _ h,mul_zero]
  · simp

theorem next_row_entry (k : ℕ) : (row (k+2)).coeff (k+1)= -((k:ℚ)+3)/2 := by
  rw [row,coeff_sub,coeff_X_mul,euler_subdiagonal,row_top]
  push_cast; ring

theorem odd_has_fraction (j : ℕ) : ¬∃ z : ℤ, (z:ℚ)=(row (2*j+2)).coeff (2*j+1) := by
  rintro ⟨z,h⟩
  rw [next_row_entry] at h
  have e : 2*(z:ℚ)= -((2*j:ℕ):ℚ)-3 := by linarith
  have e' : 2*z= -((2*j:ℕ):ℤ)-3 := by exact_mod_cast e
  omega

theorem sum_pair (j : ℕ) (hj : 0<j) : (row (2*j+1)).eval 1= -(row (2*j)).eval 1 := by
  rw [row,eval_sub,eval_mul,eval_X,one_mul]
  have e := congrArg (Polynomial.eval (0:ℚ)) (euler_reflect (2*j))
  have ev : Even (2*j) := ⟨j,by omega⟩
  simp only [eval_comp,eval_sub,eval_one,eval_X,sub_zero,eval_mul,eval_C,ev.neg_one_pow,
    one_mul,eval_zero] at e
  rw [e,←coeff_zero_eq_eval_zero,coeff_parity (2*j) 0 (by omega),if_neg (by omega),zero_sub]

theorem eval_row_sum {n N : ℕ} (h : n<N) :
    (∑ j : Fin N,(row n).coeff j.val)=(row n).eval 1 := by
  have e := congrArg (Polynomial.eval (1:ℚ))
    ((row n).as_sum_range_C_mul_X_pow' (lt_of_le_of_lt (row_degree n) h))
  rw [Fin.sum_univ_eq_sum_range]
  simpa [eval_finsetSum] using e.symm

end
end Conjectures.EulerTriangle
