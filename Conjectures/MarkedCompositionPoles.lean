module

public import Conjectures.MarkedCompositionRoots
public import Conjectures.MarkedCompositionSeries

/-! # Partial fractions from finite geometric sums -/
@[expose] public section
namespace Conjectures.MarkedComposition
open Finset PowerSeries
open scoped PowerSeries
noncomputable section

def geometric (z : ℂ) : ℂ⟦X⟧ := PowerSeries.mk (fun n => z^n)

private theorem simple_pole {j : ℕ} (hj : 0 < j) (r : ℕ) :
    (Y-C (root j r))*geometric (mode j r)=C (1-root j r) := by
  have hn := sub_ne_zero.mpr (root_ne_one hj r).symm
  have h : (Y-C (root j r))*geometric (mode j r) =
      C (1-root j r)*geometric (mode j r)-X*geometric (mode j r) := by
    simp only [Y,map_sub,map_one];ring
  rw [h]
  ext n
  cases n with
  | zero => simp [geometric,coeff_zero_eq_constantCoeff_apply]
  | succ n =>
    rw [map_sub,coeff_C_mul,coeff_succ_X_mul]
    simp only [geometric,coeff_mk,coeff_C,
      Nat.succ_ne_zero,if_false]
    rw [pow_succ,mode]
    field_simp
    <;> ring

def term (j r : ℕ) : ℂ⟦X⟧ := C (root j r*mode j r)*geometric (mode j r)

private theorem pole_term {j : ℕ} (hj : 0 < j) (r : ℕ) :
    (Y^j-C (1/2:ℂ))*term j r=∑ l∈range j,Y^l*C (root j r^(j-l)) := by
  let u := root j r
  let B : ℂ⟦X⟧ := ∑ l∈range j,Y^l*(C u)^(j-1-l)
  have e : Y^j-C (1/2:ℂ)=B*(Y-C u) := by
    rw [←root_power hj r,map_pow]
    exact ((Commute.all Y (C u)).geom_sum₂_mul j).symm
  have h : C (1-u)*C (u*mode j r)=C u := by
    rw [←map_mul]
    congr 1
    have hn : 1-u≠0 := sub_ne_zero.mpr (root_ne_one hj r).symm
    change (1-u)*(u*(1-u)⁻¹)=u
    field_simp
  rw [e]
  calc
    _ = B*((Y-C u)*geometric (mode j r)) * C (u*mode j r) := by dsimp [term,u];ring
    _ = B*C u := by rw [simple_pole hj r,mul_assoc,h]
    _ = _ := by
      unfold B
      rw [sum_mul]
      apply sum_congr rfl
      intro l hl
      rw [show j-l=(j-1-l)+1 by have := mem_range.mp hl;omega,pow_succ,map_mul,map_pow]
      ring

theorem sum_poles {j : ℕ} (hj : 0 < j) :
    (Y^j-C (1/2:ℂ))*(∑ r∈range j,term j r)=C ((j:ℂ)/2) := by
  rw [mul_sum]
  simp_rw [pole_term hj]
  rw [sum_comm]
  simp_rw [←mul_sum,←map_sum]
  rw [sum_eq_single 0]
  · simp [sum_root_power hj hj (le_refl j)]
  · intro l hl hn
    have b := mem_range.mp hl
    rw [sum_root_power hj (by omega : 0 < j-l) (Nat.sub_le j l),if_neg (by omega)]
    simp
  · simp [hj]

theorem partial_fractions {j : ℕ} (hj : 0 < j) :
    allSeries j=C (1/2:ℂ)+C (1/(2*(j:ℂ)))*(∑ r∈range j,term j r) := by
  have hn : (2*Y^j-1:ℂ⟦X⟧)≠0 := by
    intro h
    have cc := congrArg constantCoeff h
    norm_num [Y,map_ofNat] at cc
  apply mul_left_cancel₀ hn
  rw [rational_form]
  have hj' : (j:ℂ)≠0 := by exact_mod_cast hj.ne'
  have half : (2:ℂ⟦X⟧)*C (1/2:ℂ)=1 := by
    rw [show (2:ℂ⟦X⟧)=C (2:ℂ) by exact (map_ofNat _ 2).symm,←map_mul];norm_num
  have const : (2:ℂ⟦X⟧)*C (1/(2*(j:ℂ)))*C ((j:ℂ)/2)=C (1/2:ℂ) := by
    rw [show (2:ℂ⟦X⟧)=C (2:ℂ) by exact (map_ofNat _ 2).symm,←map_mul,←map_mul]
    congr 1
    field_simp <;> ring
  linear_combination -2*C (1/(2*(j:ℂ)))*(sum_poles hj) -
    (Y^j+C (1/(2*(j:ℂ)))*(∑ r∈range j,term j r))*half - const

theorem modes_coeff {j n : ℕ} (hj : 0 < j) (hn : 0 < n) :
    (unrestricted j n:ℂ)=∑ r∈range j,
      (root j r*mode j r/(2*(j:ℂ)))*mode j r^n := by
  rw [←all_coeff,partial_fractions hj,map_add,coeff_C,if_neg hn.ne',zero_add,coeff_C_mul,
    map_sum,mul_sum]
  apply sum_congr rfl
  intro r _
  simp only [term,coeff_C_mul,geometric,coeff_mk]
  ring

end
end Conjectures.MarkedComposition
