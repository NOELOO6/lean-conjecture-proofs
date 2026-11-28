module

public import Conjectures.HerscoviciDerivation
public import Mathlib.RingTheory.PowerSeries.Derivative
public import Mathlib.RingTheory.PowerSeries.Inverse

/-! # Integrating the reciprocal and reverting the formal series

All identities hold over the polynomial ring in the indeterminate t.
The primitive has zero constant term and linear coefficient one, so it
has a two-sided compositional inverse. Its derivative satisfies the
autonomous equation by the formal chain rule.
-/

@[expose] public section
namespace Conjectures.Herscovici
open PowerSeries
noncomputable section

abbrev R := Polynomial ℚ
abbrev S := PowerSeries R

def parameter : R := Polynomial.X

def rate : S := fieldPoly (C parameter) X

def inverseRate : S := invOfUnit rate 1

theorem rate_constant : constantCoeff rate=1 := by simp [rate,fieldPoly]

theorem rate_inverse : rate*inverseRate=1 := mul_invOfUnit _ _ rate_constant

def primitive : S := mk fun
  | 0 => 0
  | n+1 => Polynomial.C (((n+1 : ℕ) : ℚ)⁻¹)*coeff n inverseRate

theorem primitive_zero : constantCoeff primitive=0 := rfl

theorem primitive_one : coeff 1 primitive=1 := by
  rw [primitive,coeff_mk]
  change Polynomial.C (((1 : ℕ) : ℚ)⁻¹)*coeff 0 inverseRate=1
  rw [coeff_zero_eq_constantCoeff_apply]
  simp [inverseRate,constantCoeff_invOfUnit]

theorem cancel_nat (n : ℕ) (hn : n≠0) : Polynomial.C ((n : ℚ)⁻¹)*(n : R)=1 := by
  have h : (n : R)=Polynomial.C (n : ℚ) := by simp
  rw [h,← map_mul,inv_mul_cancel₀ (Nat.cast_ne_zero.mpr hn),map_one]

theorem primitive_derivative : derivative R primitive=inverseRate := by
  apply PowerSeries.ext
  intro n
  rw [coeff_derivative,primitive,coeff_mk]
  change Polynomial.C (((n+1 : ℕ) : ℚ)⁻¹)*coeff n inverseRate*((n:R)+1)=_
  rw [← Nat.cast_add_one,mul_right_comm,cancel_nat _ (by omega),one_mul]

def flow : S := primitive.substInvOfIsUnit (primitive_one ▸ isUnit_one)

theorem flow_zero : constantCoeff flow=0 := constantCoeff_substInvOfIsUnit ..
theorem flow_subst : HasSubst flow := HasSubst.substInvOfIsUnit ..

theorem right_inverse : primitive.subst flow=X :=
  subst_substInvOfIsUnit_right _ primitive_zero _

theorem left_inverse : flow.subst primitive=X :=
  subst_substInvOfIsUnit_left _ primitive_zero _

theorem subst_rate : rate.subst flow=fieldPoly (C parameter) flow := by
  have one : (1 : S).subst flow=1 := by
    rw [show (1:S)=C (1:R) from (map_one _).symm,subst_C,map_one]
    simp
  simp only [rate,fieldPoly,subst_mul flow_subst,subst_add flow_subst,subst_pow flow_subst,
    subst_X flow_subst,subst_C,one]
  rfl

theorem flow_derivative : derivative R flow=fieldPoly (C parameter) flow := by
  have h := congrArg (derivative R) right_inverse
  rw [derivative_subst flow_subst,primitive_derivative,derivative_X] at h
  have e := congrArg (substAlgHom (R := R) (S := R) flow_subst) rate_inverse
  rw [map_mul,map_one] at e
  simp only [coe_substAlgHom] at e
  rw [← subst_rate]
  calc
    _ = (rate.subst flow*inverseRate.subst flow)*(derivative R flow) := by rw [e,one_mul]
    _ = rate.subst flow := by rw [mul_assoc,h,mul_one]

#print axioms flow_derivative
end
end Conjectures.Herscovici
