module

public import Mathlib.RingTheory.PowerSeries.WellKnown
public import Mathlib.Tactic

/-! # Coefficients of the Riordan series (1+x)/(1−x)

The series P=1/(1−x) and Z=xP give H=(1+x)P=1+2Z.
The coefficient of degree m in P Zʲ is binomial(m,j). Thus P Hᵏ
enumerates the Delannoy sum used in the coordination array. The
coefficient of degree m+1 in Zʲ⁺¹ has the same binomial value.
-/

@[expose] public section
namespace Conjectures.Schulte
open Finset PowerSeries
open scoped PowerSeries
noncomputable section
abbrev S := ℚ⟦X⟧
def P : S := (invOneSubPow ℚ 1).val
def Z : S := X*P
def H : S := (1+X)*P

private theorem P_pow (j : ℕ) : P^j=(invOneSubPow ℚ j).val := by
  unfold P
  simp only [invOneSubPow_eq_inv_one_sub_pow,pow_one,Units.val_pow_eq_pow_val]

theorem H_eq : H=1+C (2:ℚ)*Z := by
  have u := (invOneSubPow ℚ 1).inv_val
  rw [invOneSubPow_inv_eq_one_sub_pow,pow_one] at u
  change (1-X)*P=1 at u
  unfold H Z
  rw [show (C (2:ℚ):S)=2 from map_ofNat C 2]
  linear_combination u

theorem coeff_basis (m j : ℕ) : coeff m (P*Z^j)=(m.choose j:ℚ) := by
  have eq : P*Z^j=P^(j+1)*X^j := by unfold Z; rw [mul_pow,pow_succ]; ring
  rw [eq,coeff_mul_X_pow',P_pow,invOneSubPow_val_succ_eq_mk_add_choose,coeff_mk]
  by_cases h : j ≤ m
  · rw [if_pos h,show j+(m-j)=m by omega]
  · rw [if_neg h,Nat.choose_eq_zero_of_lt (by omega),Nat.cast_zero]

private theorem power_expansion (k : ℕ) :
    H^k=∑ j∈range (k+1), C ((k.choose j:ℚ)*2^j)*Z^j := by
  rw [H_eq,add_comm,add_pow]
  apply sum_congr rfl
  intro j _
  simp [mul_pow,mul_comm,mul_left_comm]

def del (m k : ℕ) : ℕ := ∑ j∈range (k+1),m.choose j*k.choose j*2^j
theorem coeff_del (m k : ℕ) : coeff m (P*H^k)=(del m k:ℚ) := by
  rw [power_expansion,mul_sum,map_sum]
  unfold del
  push_cast
  apply sum_congr rfl
  intro j _
  rw [show P*(C ((k.choose j:ℚ)*2^j)*Z^j)=C ((k.choose j:ℚ)*2^j)*(P*Z^j) by ring,
    coeff_C_mul,coeff_basis]
  ring

theorem coeff_row (m k : ℕ) : coeff (m+1) (H^(k+1))=(del (m+1) k+del m k:ℕ) := by
  have eq : H^(k+1)=P*H^k+X*(P*H^k) := by
    calc _ = ((1+X)*P)*H^k := pow_succ' H k
         _ = _ := by ring
  rw [eq,map_add,coeff_succ_X_mul,coeff_del,coeff_del,Nat.cast_add]

theorem coeff_positive (m a : ℕ) :
    coeff (m+1) (H^a)=∑ j∈range a,(a.choose (j+1):ℚ)*2^(j+1)*m.choose j := by
  rw [power_expansion,map_sum,sum_range_succ']
  simp only [pow_zero,mul_one,Nat.choose_zero_right,Nat.cast_one,map_one,coeff_one,if_neg (by omega : m+1≠0),add_zero]
  apply sum_congr rfl
  intro j _
  have eq : Z^(j+1)=X*(P*Z^j) := by rw [pow_succ']; unfold Z; ring
  rw [coeff_C_mul,eq,coeff_succ_X_mul,coeff_basis]

end
end Conjectures.Schulte
