module

public import Conjectures.PowerSeriesFixedPoint
public import Conjectures.ReversionContinuity

/-! # The formal flow of a perturbed reciprocal coordinate

Write Y = x + t x² V. Translation by t in the coordinate U(x)/x
gives a coefficientwise contracting equation for V. The construction
uses only ring operations, so it also works at t = 0 and modulo an ideal.
-/

@[expose] public section
namespace Conjectures.TranslationFlow
open PowerSeries Finset
open scoped PowerSeries
open Conjectures.Reversion Conjectures.SeriesFixedPoint
noncomputable section
variable {R S : Type*} [CommRing R] [CommRing S]

def factor (t : R) (v : R⟦X⟧) : R⟦X⟧ := 1+X*(C t*v)

def term (t : R) (v : R⟦X⟧) (k : ℕ) : R⟦X⟧ :=
  v*((∑ j ∈ range k, (factor t v)^j)-1)

def step (u : ℕ → R) (t : R) (v : R⟦X⟧) : R⟦X⟧ :=
  factor t v + mk fun d => ∑ k ∈ Icc 1 d, u k*coeff (d-k) (term t v k)

private theorem close_mul_same {n : ℕ} {a b c d : R⟦X⟧}
    (hab : Close n a b) (hcd : Close n c d) : Close n (a*c) (b*d) := by
  have h₁ := close_const_mul c hab
  have h₂ := close_const_mul b hcd
  convert dvd_add h₁ h₂ using 1 <;> ring

theorem factor_close {n : ℕ} {v w : R⟦X⟧} (h : Close n v w) (t : R) :
    Close (n+1) (factor t v) (factor t w) := by
  unfold factor Close
  rw [show 1+X*(C t*v)-(1+X*(C t*w))=X*(C t*(v-w)) by ring,pow_succ']
  exact mul_dvd_mul dvd_rfl (dvd_mul_of_dvd_right h _)

theorem term_close {n : ℕ} {v w : R⟦X⟧} (h : Close n v w) (t : R) (k : ℕ) :
    Close n (term t v k) (term t w k) := by
  have f : Close n (factor t v) (factor t w) :=
    dvd_trans (pow_dvd_pow _ (by omega : n≤n+1)) (factor_close h t)
  apply close_mul_same h
  apply close_sub _ (close_refl _ _)
  unfold Close
  rw [← Finset.sum_sub_distrib]
  exact dvd_sum fun j _ => close_pow f j

theorem step_contracting (u : ℕ → R) (t : R) : Contracting (step u t) := by
  intro n v w h
  apply close_add (factor_close h t)
  apply (close_iff ..).mpr
  intro d hd
  simp only [coeff_mk]
  apply sum_congr rfl
  intro k hk
  have hk' := mem_Icc.mp hk
  rw [(close_iff ..).mp (term_close h t k) (d-k) (by omega)]

def velocity (u : ℕ → R) (t : R) : R⟦X⟧ := limit (step u t)

theorem velocity_fixed (u : ℕ → R) (t : R) :
    velocity u t=step u t (velocity u t) := fixed (step_contracting u t)

theorem coefficient (u : ℕ → R) (t : R) (d : ℕ) :
    coeff d (velocity u t)=coeff d (factor t (velocity u t))+
      ∑ k ∈ Icc 1 d, u k * coeff (d-k) (term t (velocity u t) k) := by
  conv_lhs => rw [velocity_fixed,step,map_add,coeff_mk]

@[simp] theorem velocity_zero_coeff (u : ℕ → R) (t : R) : coeff 0 (velocity u t)=1 := by
  rw [coefficient];simp [factor]

@[simp] theorem factor_zero (t : R) (v : R⟦X⟧) : coeff 0 (factor t v)=1 := by simp [factor]

@[simp] theorem factor_succ (d : ℕ) (t : R) (v : R⟦X⟧) :
    coeff (d+1) (factor t v)=t*coeff d v := by simp [factor,coeff_succ_X_mul]

theorem term_zero (u : ℕ → R) (t : R) (k : ℕ) :
    coeff 0 (term t (velocity u t) k)=(k:R)-1 := by
  have hv : constantCoeff (velocity u t)=1 := by simpa only [←coeff_zero_eq_constantCoeff_apply] using velocity_zero_coeff u t
  simp [term,coeff_zero_eq_constantCoeff_apply,factor,hv]

private theorem map_term (f : R →+* S) (t : R) (v : R⟦X⟧) (k : ℕ) :
    map f (term t v k)=term (f t) (map f v) k := by
  simp [term,factor,map_X,map_C]

theorem map_velocity (f : R →+* S) (u : ℕ → R) (t : R) :
    map f (velocity u t)=velocity (fun k => f (u k)) (f t) := by
  apply unique (step_contracting _ _)
  conv_lhs => rw [velocity_fixed]
  ext d
  simp only [step,map_add,coeff_map,coeff_mk, map_sum,map_mul]
  simp only [factor,map_add,map_one,map_mul,map_X,map_C] at *
  simp only [←coeff_map, map_term,map_one,map_mul,map_X,map_C]

end
end Conjectures.TranslationFlow
