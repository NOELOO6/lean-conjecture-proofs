module

public import Conjectures.HannaScaledProduct

/-! # Translating the deformed exponential

For any scalar c, multiplying the weighted product sum by E(x,q)
gives E((1+c)x,q). After telescoping, the coefficient identity is the
binomial expansion of (1+c)^n.
-/

@[expose] public section
namespace Conjectures.HannaScaled
open Finset PowerSeries
open scoped PowerSeries
noncomputable section
variable {K : Type*} [Field K] [CharZero K]

theorem summand_coeff (q c : K) {n j : ℕ} (hj : j≤n) :
    coeff n (summand q c j*expQ q)=
      q^(n.choose 2)/(n.factorial:K)*(c^j*(n.choose j:K)) := by
  rw [summand,mul_assoc,product_cancel,coeff_C_mul,show C (q^j.choose 2)*X^j*rescale (q^j) (expQ q)=
    C (q^j.choose 2)*(X^j*rescale (q^j) (expQ q)) by ring,coeff_C_mul,
    coeff_X_pow_mul',if_pos hj,coeff_rescale,expQ,coeff_mk]
  have tri : n.choose 2=j.choose 2+j*(n-j)+(n-j).choose 2 := by
    convert tri_add j (n-j) using 1;rw [Nat.add_sub_of_le hj]
  have fac : (n.choose j:K)*(j.factorial:K)*((n-j).factorial:K)=(n.factorial:K) := by
    exact_mod_cast Nat.choose_mul_factorial_mul_factorial hj
  rw [tri,pow_add,pow_add,pow_mul]
  have f1 : (j.factorial:K)≠0 := Nat.cast_ne_zero.mpr j.factorial_ne_zero
  have f2 : ((n-j).factorial:K)≠0 := Nat.cast_ne_zero.mpr (n-j).factorial_ne_zero
  have ch : (n.choose j:K)≠0 := Nat.cast_ne_zero.mpr (Nat.choose_pos hj).ne'
  rw [← fac]
  field_simp [f1,f2,ch] <;> ring

theorem translation (q c : K) : total q c*expQ q=rescale (1+c) (expQ q) := by
  ext n
  rw [total_product_coeff,coeff_rescale,show coeff n (expQ q)=q^n.choose 2/(n.factorial:K) from coeff_mk _ _]
  rw [sum_congr rfl (fun j hj => summand_coeff q c (n:=n) (Nat.le_of_lt_succ (mem_range.mp hj)))]
  rw [← mul_sum,add_comm (1:K),add_pow]
  simp only [one_pow,mul_one]
  ring

theorem hanna_general (q : K) :
    logQ q=X*total q (q-1) ∧ (expQ q)⁻¹=total q (-1) := by
  have unit : expQ q≠0 := fun h => by
    have eq:=exp_constant q;rw [h,map_zero] at eq;exact zero_ne_one eq
  constructor
  · apply mul_right_cancel₀ unit
    rw [log_cancel,mul_assoc,translation,show (1:K)+(q-1)=q by ring]
  · apply mul_right_cancel₀ unit
    rw [PowerSeries.inv_mul_cancel _ (by simp [exp_constant]),translation,add_neg_cancel]
    ext n
    cases n with
    | zero => simp [coeff_rescale,expQ]
    | succ n => simp [coeff_rescale]

end
end Conjectures.HannaScaled
