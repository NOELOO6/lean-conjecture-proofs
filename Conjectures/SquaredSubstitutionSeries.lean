module

public import Conjectures.SquaredSubstitutionFixedPoint

/-! # Normalizing the original composition equation and changing coefficients -/

@[expose] public section
namespace Conjectures.SquaredSubstitution
open PowerSeries Reversion
open scoped PowerSeries
noncomputable section
variable {R : Type*} [CommRing R]

def defines (A : PS R) := constantCoeff A=0 ∧ coeff 1 A=1 ∧
  subst (A^2) A*(1-2*A)=X*A

theorem unit_to_series {u : PS R} (h : constantCoeff u=1) (e : u*factor u=1) :
    defines (X*u) := by
  refine ⟨by simp,by rw [show 1=0+1 by decide,coeff_succ_X_mul,coeff_zero_eq_constantCoeff_apply,h],?_⟩
  have hx : Vanish ((X*u)^2) := by simp [Vanish]
  let hs:=HasSubst.of_constantCoeff_zero' hx
  rw [subst_mul hs,subst_X hs]
  have q : (X*u)^2=inner u := by simp [inner,mul_pow]
  rw [q]
  calc
    inner u*subst (inner u) u*(1-2*(X*u))=X^2*u*(u*factor u) := by simp only [factor,inner];ring
    _ = X*(X*u) := by rw [e];ring

theorem series_to_unit {A : PS ℤ} (h : defines A) : ∃ u : PS ℤ,
    A=X*u ∧ constantCoeff u=1 ∧ u*factor u=1 := by
  obtain ⟨zero,one,e⟩:=h
  obtain ⟨u,hu⟩:=X_dvd_iff.mpr zero
  have init : constantCoeff u=1 := by
    rw [hu,show 1=0+1 by decide,coeff_succ_X_mul,coeff_zero_eq_constantCoeff_apply] at one
    exact one
  refine ⟨u,hu,init,?_⟩
  have x : (X:PS ℤ)≠0 := X_ne_zero
  have un : u≠0 := by intro he;rw [he,map_zero] at init;norm_num at init
  rw [hu] at e
  have hx : Vanish ((X*u)^2) := by simp [Vanish]
  let hs:=HasSubst.of_constantCoeff_zero' hx
  rw [subst_mul hs,subst_X hs,show (X*u)^2=inner u by simp [inner,mul_pow]] at e
  apply mul_left_cancel₀ (mul_ne_zero (pow_ne_zero 2 x) un : X^2*u≠0)
  calc
    X^2*u*(u*factor u)=inner u*subst (inner u) u*(1-2*(X*u)) := by simp only [factor,inner];ring
    _ = X*(X*u) := e
    _ = X^2*u*1 := by ring

theorem exactly_one : ∃! A : PS ℤ,defines A := by
  refine ⟨X*solution ℤ,unit_to_series solution_one solution_eq,?_⟩
  intro A h;obtain ⟨u,e,c,v⟩:=series_to_unit h
  rw [e,solution_unique c v]

theorem map_solution {S : Type*} [CommRing S] (φ : R →+* S) :
    map φ (solution R)=solution S := by
  let u:=solution R
  have init : constantCoeff (map φ u)=1 := by
    rw [← coeff_zero_eq_constantCoeff_apply,coeff_map,coeff_zero_eq_constantCoeff_apply,solution_one,map_one]
  apply solution_unique init
  have e:=congrArg (map φ) (solution_eq (R:=R))
  have vs:=HasSubst.of_constantCoeff_zero' (inner_zero u)
  change map φ (u*factor u)=map φ 1 at e
  simp only [factor,map_mul,map_sub,map_one,map_ofNat,map_X] at e ⊢
  have comp : map φ (subst (inner u) u)=subst (map φ (inner u)) (map φ u) := map_subst vs u
  rw [comp] at e
  simpa only [inner,map_mul,map_pow,map_X] using e

end
end Conjectures.SquaredSubstitution
