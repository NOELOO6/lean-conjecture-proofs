module

public import Conjectures.HannaNormalized
public import Mathlib.FieldTheory.Finite.Basic

/-! # Extracting ternary digits from the Catalan generating series

Multiplication by a series in X³ preserves the three residue classes
of exponents. The identities below describe the classes that survive
in the powers needed for Hanna's normalized coefficient.
-/

@[expose] public section

namespace Conjectures.Hanna.Ternary
open PowerSeries
open scoped PowerSeries
noncomputable section

abbrev R := (ZMod 3)⟦X⟧
abbrev E := expand 3 (by decide : (3:ℕ)≠0) (R := ZMod 3)

theorem cube (f : R) : f^3=E f := by
  have h := MvPowerSeries.map_frobenius_expand (R := ZMod 3) (f := f) 3 (by decide)
  rw [ZMod.frobenius_zmod,MvPowerSeries.map_id] at h
  exact h.symm

theorem three_zero : (3:R)=0 := by
  rw [← map_ofNat (C (R := ZMod 3)) 3,show (3:ZMod 3)=0 by decide,map_zero]

def digits (a b c : R) := E a + X*E b + X^2*E c

theorem digits_mul (a b c g : R) :
    digits a b c * E g = digits (a*g) (b*g) (c*g) := by
  simp only [digits,map_mul]
  ring

private theorem shifted (f : R) (k i j : ℕ) (hi : i<3) (hj : j<3) :
    coeff (3*k+i) (X^j*E f) = if i=j then coeff k f else 0 := by
  rw [coeff_X_pow_mul']
  by_cases h : i=j
  · subst j
    simp [coeff_expand_mul]
  · simp only [if_neg h]
    split_ifs with le
    · exact coeff_expand_of_not_dvd 3 (by decide) _ (by omega)
    · rfl

theorem extract (a b c : R) (k i : ℕ) (hi : i<3) :
    coeff (3*k+i) (digits a b c)=
      if i=0 then coeff k a else if i=1 then coeff k b else coeff k c := by
  unfold digits
  simp only [map_add]
  conv_lhs => arg 1; arg 1; rw [← one_mul (E a),← pow_zero (X:R)]
  conv_lhs => arg 1; arg 2; rw [← pow_one (X:R)]
  rw [shifted _ _ _ 0 hi (by decide),shifted _ _ _ 1 hi (by decide),
    shifted _ _ _ 2 hi (by decide)]
  rcases (show i=0 ∨ i=1 ∨ i=2 by omega) with rfl|rfl|rfl <;> simp

def f (c : R) : R := 1+X-X^2*E c
def a (c : R) : R := 1+X^2*E c
def b (c : R) : R := 1+X*E c

theorem f_digits (c : R) : f c=digits 1 1 (-c) := by
  simp [f,digits,sub_eq_add_neg]

theorem a_digits (c : R) : a c=digits 1 0 c := by simp [a,digits]

theorem af_digits (c : R) :
    a c*f c=digits (1+X*c) (1-X*c^2) 0 := by
  simp only [a,f,digits,map_one,map_add,map_mul,map_sub,map_pow,expand_X,map_zero,
    mul_zero,add_zero]
  ring

theorem af_sq_digits (c : R) :
    a c*(f c)^2=digits (a c) (-X*c^2+X*c-1) (X*c^2-c+1) := by
  simp only [a,f,digits,map_one,map_add,map_mul,map_sub,map_pow,expand_X,map_neg]
  rw [← cube (E c)]
  linear_combination (X-(E c)^2*X^5)*three_zero

theorem a_eq (c : R) (hc : c=1+X*c^2) : a c=(1-X)*c := by
  rw [a,← cube]
  linear_combination -(1+X*c)*hc

theorem bf_sq_digits (c : R) (hc : c=1+X*c^2) :
    b c*(f c)^2=digits (a c) 0 (1+X*c^3) := by
  have hu := congrArg E hc
  simp only [map_one,map_add,map_mul,map_pow,expand_X] at hu
  rw [a_eq c hc]
  simp only [b,f,digits,map_one,map_add,map_sub,map_mul,map_pow,expand_X,map_zero,
    mul_zero,add_zero]
  linear_combination (X-1)*hu + (X-(E c)^2*X^3)*three_zero

theorem deriv_f (c : R) : derivative (ZMod 3) (f c)=b c := by
  have du : derivative (ZMod 3) (E c)=0 := by
    rw [← cube,derivative_pow,show ((3:ℕ):R)=0 from three_zero,zero_mul,zero_mul]
  simp only [f,b,map_sub,map_add,derivative_one,derivative_X,zero_add,
    Derivation.leibniz,smul_eq_mul,du,mul_zero,zero_add,derivative_pow]
  norm_num
  linear_combination -(X*E c)*three_zero

end
end Conjectures.Hanna.Ternary
