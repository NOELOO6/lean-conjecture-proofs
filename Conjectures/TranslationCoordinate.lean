module

public import Conjectures.TranslationFlow
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.BigOperators.Intervals

/-! # Translation in the reciprocal coordinate

The fixed-point solution satisfies x U(Y) = (U(x) − tx) Y. This identity
will identify repeated substitution with addition of translation times.
-/

@[expose] public section
namespace Conjectures.TranslationFlow
open PowerSeries Finset
open scoped PowerSeries
open Conjectures.Reversion
noncomputable section
variable {R : Type*} [CommRing R]

def coord (u : ℕ → R) : R⟦X⟧ := mk fun k => if k=0 then 1 else u k
def flow (u : ℕ → R) (t : R) : R⟦X⟧ := X*factor t (velocity u t)

@[simp] theorem coord_constant (u : ℕ → R) : constantCoeff (coord u)=1 := by
  simp [coord,←coeff_zero_eq_constantCoeff_apply]
@[simp] theorem flow_constant (u : ℕ → R) (t : R) : constantCoeff (flow u t)=0 := by simp [flow]
@[simp] theorem flow_coeff_one (u : ℕ → R) (t : R) : coeff 1 (flow u t)=1 := by
  simpa [flow] using coeff_succ_X_mul 0 (factor t (velocity u t))
theorem flow_coeff (u : ℕ → R) (t : R) (n : ℕ) :
    coeff (n+2) (flow u t)=t*coeff n (velocity u t) := by
  rw [flow,coeff_succ_X_mul,factor_succ]

private def weighted (u : ℕ → R) (family : ℕ → R⟦X⟧) : R⟦X⟧ :=
  mk fun d => ∑ k ∈ Icc 1 d, u k*coeff (d-k) (family k)

private theorem weighted_sub (u : ℕ → R) (f g : ℕ → R⟦X⟧) :
    weighted u (fun k => f k-g k)=weighted u f-weighted u g := by
  ext d;simp [weighted,mul_sub,sum_sub_distrib]

private theorem weighted_shift (u : ℕ → R) (t : R) (f : ℕ → R⟦X⟧) :
    weighted u (fun k => X*(C t*f k))=X*(C t*weighted u f) := by
  ext d
  cases d with
  | zero => simp [weighted]
  | succ d =>
    simp only [weighted,coeff_mk,coeff_succ_X_mul,coeff_C_mul]
    rw [sum_Icc_succ_top (by omega : 1≤d+1)]
    simp only [Nat.sub_self,coeff_zero_eq_constantCoeff_apply,map_mul,constantCoeff_X,zero_mul,mul_zero,add_zero]
    rw [mul_sum]
    apply sum_congr rfl
    intro k hk
    have hk' := mem_Icc.mp hk
    rw [show d+1-k=(d-k)+1 by omega,coeff_succ_X_mul,coeff_C_mul];ring

private theorem range_split {A : Type*} [AddCommMonoid A] (d : ℕ) (f : ℕ → A) :
    ∑ k∈range (d+1), f k=f 0+∑ k∈Icc 1 d, f k := by
  rw [show range (d+1)=insert 0 (Icc 1 d) by ext k;simp;omega, sum_insert (by simp)]

private theorem coord_subst (u : ℕ → R) (c : R⟦X⟧) :
    subst (X*c) (coord u)=1+weighted u (fun k => c^k) := by
  ext d
  rw [coeff_comp _ _ (by simp [Vanish]),range_split]
  simp only [coord,coeff_mk,if_pos,pow_zero,one_mul,map_add,weighted]
  congr 1
  apply sum_congr rfl
  intro k hk
  have hh := mem_Icc.mp hk
  rw [if_neg (by omega),mul_pow,coeff_X_pow_mul',if_pos hh.2]

private theorem coord_mul (u : ℕ → R) (c : R⟦X⟧) :
    coord u*c=c+weighted u (fun _ => c) := by
  ext d
  rw [coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => coeff i (coord u)*coeff j c),range_split]
  simp only [coord,coeff_mk,if_pos,one_mul,Nat.sub_zero,map_add,weighted]
  congr 1
  apply sum_congr rfl
  intro k hk
  have hh := mem_Icc.mp hk
  rw [if_neg (by omega)]

theorem coordinate_eq (u : ℕ → R) (t : R) :
    X * subst (flow u t) (coord u)=(coord u-C t*X)*flow u t := by
  let v := velocity u t
  let c := factor t v
  have h (k : ℕ) : c^k-c=X*(C t*term t v k) := by
    have e := mul_geom_sum c k
    have hc : c-1=X*(C t*v) := by dsimp [c,factor];ring
    dsimp [term];change c^k-c=X*(C t*(v*((∑ j∈range k,c^j)-1)))
    linear_combination -e+((∑ j∈range k,c^j)-1)*hc
  have hw : weighted u (fun k => c^k)-weighted u (fun _ => c) =
      X*(C t*weighted u (term t v)) := by
    rw [←weighted_sub,show (fun k => c^k-c)=(fun k => X*(C t*term t v k)) from funext h,weighted_shift]
  have hv : v=c+weighted u (term t v) := velocity_fixed u t
  have hc : c=1+X*(C t*v) := rfl
  change X*subst (X*c) (coord u)=(coord u-C t*X)*(X*c)
  rw [coord_subst]
  have hprod := coord_mul u c
  linear_combination X*hw-X*(X*C t)*hv-X*hc-X*hprod

end
end Conjectures.TranslationFlow
