module

public import Conjectures.InvolutionOrdinarySeries

/-! # The fourth-order recurrence for zero neighboring transpositions

The ordinary-series substitution for avoiding adjacent pairs transports
the differential equation for the unrestricted involution numbers into
the recurrence in the title of OEIS A170941.
-/

@[expose] public section
namespace Conjectures.Involution
open PowerSeries Finset
noncomputable section

theorem pop_ode : X^3*derivative ℝ I=(1-X-X^2)*I-1 := by
  apply PowerSeries.ext
  intro n
  rw [sub_mul,sub_mul,one_mul,show X*I=X^1*I by rw [pow_one]]
  simp only [map_sub,coeff_X_pow_mul',coeff_derivative,I,coeff_mk,coeff_one]
  match n with
  | 0 | 1 | 2 => norm_num [pop,number_zero,number_one,number_rec]
  | m+3 =>
    simp only [show 3≤m+3 by omega,show 1≤m+3 by omega,show 2≤m+3 by omega,if_true,
      show m+3≠0 by omega,if_false,Nat.add_sub_cancel,show m+3-1=m+2 by omega,
      show m+3-2=m+1 by omega,sub_zero]
    have e := pop_rec (m+1)
    push_cast at *
    linarith

theorem dH : derivative ℝ H= -2*X*H^2 := by
  have h := congrArg (derivative ℝ) BH
  simp only [B,Derivation.leibniz,map_add,Derivation.map_one_eq_zero,derivative_pow,derivative_X,
    Nat.cast_ofNat,zero_add,Nat.reduceSub,pow_one,mul_one] at h
  have b := BH
  unfold B at b
  linear_combination H*h-(derivative ℝ H)*b

theorem darg : derivative ℝ arg=(1-X^2)*H^2 := by
  rw [arg,Derivation.leibniz,derivative_X,dH]
  have b := BH
  unfold B at b
  linear_combination -H*b

theorem avoiding_ode : X^3*derivative ℝ avoidingSeries=
    (1-X-X^2+X^3-X^4)*avoidingSeries-(1-X^2) := by
  have e := congrArg (substAlgHom arg_subst (R:=ℝ)) pop_ode
  simp only [map_mul,map_sub,map_pow,map_one,substAlgHom_X,coe_substAlgHom] at e
  have bh := BH
  unfold B at bh
  rw [avoidingSeries,Derivation.leibniz,derivative_subst arg_subst,dH,darg]
  unfold arg at e ⊢
  linear_combination (1-X^2)*e-(H*X^2-X^2+1)*(I.subst (X*H))*bh

theorem avoiding_rec (m : ℕ) : (frequency (m+4) 0:ℝ)=
    frequency (m+3) 0+((m:ℝ)+3)*frequency (m+2) 0-frequency (m+1) 0+frequency m 0 := by
  have h := congrArg (coeff (m+4)) avoiding_ode
  rw [sub_mul,add_mul,sub_mul,sub_mul,one_mul,show X*avoidingSeries=X^1*avoidingSeries by rw [pow_one]] at h
  simp only [map_sub,map_add,coeff_X_pow_mul',coeff_derivative,coeff_one,coeff_X_pow,
    show 1≤m+4 by omega,show 2≤m+4 by omega,show 3≤m+4 by omega,show 4≤m+4 by omega,
    if_true,show m+4≠0 by omega,show m+4≠2 by omega,show 2≠m+4 by omega,if_false,
    Nat.add_sub_cancel,show m+4-3=m+1 by omega,show m+4-2=m+2 by omega,
    show m+4-1=m+3 by omega,coeff_avoiding,Nat.cast_add,Nat.cast_one] at h
  linarith

end
end Conjectures.Involution
