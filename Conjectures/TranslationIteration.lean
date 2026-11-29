module

public import Conjectures.TranslationCoordinate

/-! # Composition adds the translation times in the reciprocal coordinate -/

@[expose] public section
namespace Conjectures.TranslationFlow
open PowerSeries
open scoped PowerSeries
open Conjectures.Reversion
noncomputable section
variable {R : Type*} [CommRing R]

@[simp] theorem flow_vanish (u : ℕ → R) (t : R) : Vanish (flow u t) := by simp [Vanish,flow]

private theorem coordinate_unique (u : ℕ → R) (t : R) {y z : R⟦X⟧}
    (hy : Vanish y) (hz : Vanish z)
    (e : X*subst y (coord u)=(coord u-C t*X)*y)
    (f : X*subst z (coord u)=(coord u-C t*X)*z) : y=z := by
  have close (n : ℕ) : Close n y z := by
    induction n with
    | zero => simp [Close]
    | succ n ih =>
      have h := close_comp hy hz ih (close_refl n (coord u))
      have h₁ := mul_dvd_mul (dvd_rfl : (X:R⟦X⟧) ∣ X) h
      have h₂ := mul_dvd_mul (X_dvd_iff.mpr (show constantCoeff (coord u-C t*X-1)=0 by simp)) ih
      rw [←pow_succ'] at h₁ h₂
      apply dvd_sub h₁ h₂ |>.trans
      have same : X*(subst y (coord u)-subst z (coord u))-(coord u-C t*X-1)*(y-z)=y-z := by
        linear_combination e-f
      rw [same]
  ext n
  exact (close_iff ..).mp (close (n+1)) n (by omega)

variable [IsDomain R]

theorem add_time (u : ℕ → R) (s t : R) :
    subst (flow u t) (flow u s)=flow u (s+t) := by
  let y := flow u t
  let z := subst y (flow u s)
  have hs : HasSubst (flow u s) := HasSubst.of_constantCoeff_zero' (flow_vanish u s)
  have ht : HasSubst y := HasSubst.of_constantCoeff_zero' (flow_vanish u t)
  have vz : Vanish z := (comp_constant (flow_vanish u t) _).trans (flow_vanish u s)
  apply coordinate_unique u (s+t) vz (flow_vanish ..) _ (coordinate_eq ..)
  have e := congrArg (subst (S:=R) y) (coordinate_eq u s)
  change subst y (X*subst (flow u s) (coord u)) = subst y ((coord u-C s*X)*flow u s) at e
  simp only [subst_mul ht,subst_sub ht,subst_X ht,subst_C,subst_comp_subst_apply hs ht] at e
  change y*subst z (coord u)=(subst y (coord u)-C s*y)*z at e
  have f : X*subst y (coord u)=(coord u-C t*X)*y := coordinate_eq u t
  have ne : y≠0 := by
    intro h
    have a : coeff 1 y=1 := flow_coeff_one u t
    rw [h,map_zero] at a
    exact zero_ne_one a
  apply mul_left_cancel₀ ne
  rw [map_add]
  linear_combination X*e+z*f

/-- Ordinary functional iteration by repeated substitution, starting with x. -/
def iterate (f : R⟦X⟧) : ℕ → R⟦X⟧
  | 0 => X
  | k+1 => subst f (iterate f k)

theorem time_zero (u : ℕ → R) : flow u 0=X := by simp [flow,factor]

theorem iterate_time (u : ℕ → R) (k : ℕ) : iterate (flow u 1) k=flow u (k:R) := by
  induction k with
  | zero => simp [iterate,time_zero]
  | succ k ih => rw [iterate,ih,add_time,Nat.cast_succ]

end
end Conjectures.TranslationFlow
