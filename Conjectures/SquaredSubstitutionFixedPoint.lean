module

public import Conjectures.ReversionContinuity
public import Conjectures.PowerSeriesFixedPoint
public import Mathlib.RingTheory.PowerSeries.Inverse
public import Mathlib.RingTheory.PowerSeries.Expand

/-! # Fixed points of Hanna's squared-substitution equation

After A=xU, the normalized equation becomes
U(x) U(x²U(x)²)(1−2xU(x)) = 1. Updating U by its residual improves
agreement by one power of x. The outer substitution samples the old
coefficients only in degrees at least twice their index.
-/

@[expose] public section
namespace Conjectures.SquaredSubstitution
open PowerSeries Finset Reversion
open scoped PowerSeries
noncomputable section
variable {R : Type*} [CommRing R]
abbrev S (R : Type*) [CommRing R] := R⟦X⟧
def normal (u : S R) := 1+u-C (constantCoeff u)
def inner (u : S R) := (X:S R)^2*u^2
def factor (u : S R) := subst (inner u) u*(1-2*X*u)
def update (u : S R) := normal u+1-normal u*factor (normal u)

theorem norm_one (u : S R) : constantCoeff (normal u)=1 := by simp [normal]
theorem norm_of_one {u : S R} (h : constantCoeff u=1) : normal u=u := by simp [normal,h]
theorem inner_zero (u : S R) : Vanish (inner u) := by simp [Vanish,inner]
theorem factor_one {u : S R} (h : constantCoeff u=1) : constantCoeff (factor u)=1 := by
  simp [factor,comp_constant (inner_zero u),h]
theorem update_one (u : S R) : constantCoeff (update u)=1 := by
  simp [update,factor_one (norm_one u),norm_one]

theorem normal_close {n : ℕ} (hn : 0<n) {u v : S R} (h : Close n u v) :
    Close n (normal u) (normal v) := by
  have eq:= (close_iff ..).mp h 0 hn
  rw [coeff_zero_eq_constantCoeff_apply,coeff_zero_eq_constantCoeff_apply] at eq
  simpa only [normal,eq,Close,sub_sub_sub_cancel_right,add_sub_add_left_eq_sub] using h

theorem sub_improves {n : ℕ} (hn : 0<n) {u v : S R} (h : Close n u v) :
    Close (n+1) (subst (inner u) u) (subst (inner v) v) := by
  have iu:=inner_zero u
  have iv:=inner_zero v
  have inside : Close (n+1) (inner u) (inner v) := by
    have p := mul_dvd_mul (dvd_refl (X:S R)) (close_pow h 2)
    rw [← pow_succ'] at p
    exact p.trans ⟨X,by unfold inner;ring⟩
  have first:=close_comp iu iv inside (close_refl (n+1) u)
  have second : Close (n+1) (subst (inner v) u) (subst (inner v) v) := by
    let hs:=HasSubst.of_constantCoeff_zero' iv
    change X^(n+1)∣subst (inner v) u-subst (inner v) v
    rw [← subst_sub hs]
    obtain ⟨w,hw⟩:=h
    rw [hw,subst_mul hs,subst_pow hs,subst_X hs,inner,mul_pow,← pow_mul]
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (pow_dvd_pow _ (by omega : n+1≤2*n)) _) _
  change X^(n+1)∣_
  convert dvd_add first second using 1 <;> ring

theorem factor_close {n : ℕ} (hn : 0<n) {u v : S R} (h : Close n u v) :
    Close (n+1) (factor u) (factor v) := by
  have p:=mul_dvd_mul (dvd_refl (X:S R)) h
  rw [← pow_succ'] at p
  have other : Close (n+1) (1-2*X*u) (1-2*X*v) := by
    convert dvd_mul_of_dvd_right p (-2) using 1 <;> ring
  have a:=dvd_mul_of_dvd_left (sub_improves hn h) (1-2*X*u)
  have b:=dvd_mul_of_dvd_right other (subst (inner v) v)
  convert dvd_add a b using 1 <;> unfold factor <;> ring

theorem contracting : SeriesFixedPoint.Contracting (update (R:=R)) := by
  intro n u v h
  by_cases hn : n=0
  · subst n;apply (close_iff ..).mpr;intro i hi
    rw [show i=0 by omega,coeff_zero_eq_constantCoeff_apply,coeff_zero_eq_constantCoeff_apply,update_one,update_one]
  · have npos : 0<n := by omega
    have uv:=normal_close npos h
    have vanish : X∣1-factor (normal u) := X_dvd_iff.mpr (by simp [factor_one (norm_one u)])
    have a:=mul_dvd_mul uv vanish
    rw [← pow_succ] at a
    have b:=dvd_mul_of_dvd_right (factor_close npos uv) (-normal v)
    convert dvd_add a b using 1 <;> unfold update <;> ring

def solution (R : Type*) [CommRing R] : S R := SeriesFixedPoint.limit update
theorem solution_one : constantCoeff (solution R)=1 := by
  have h:=SeriesFixedPoint.fixed (R:=R) contracting
  exact (congrArg constantCoeff h).trans (update_one _)

theorem solution_eq : solution R*factor (solution R)=1 := by
  have h:=SeriesFixedPoint.fixed (R:=R) contracting
  change solution R=update (solution R) at h
  rw [update,norm_of_one solution_one] at h
  linear_combination h

theorem solution_unique {u : S R} (h : constantCoeff u=1) (e : u*factor u=1) : u=solution R := by
  apply SeriesFixedPoint.unique contracting
  simp [update,norm_of_one h,e]

end
end Conjectures.SquaredSubstitution
