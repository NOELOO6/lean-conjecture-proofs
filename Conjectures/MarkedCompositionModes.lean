module

public import Conjectures.MarkedCompositionRoots
public import Mathlib.Analysis.SpecificLimits.Normed

/-! # Distinct modes and the positive dominant root -/
@[expose] public section
namespace Conjectures.MarkedComposition
open Finset Complex
noncomputable section

abbrev Index (k : ℕ) := Σ j : Fin k, Fin (j.val+1)

def freq {k : ℕ} (i : Index k) := mode (i.1.val+1) i.2.val

theorem freq_inj (k : ℕ) : Function.Injective (@freq k) := by
  rintro ⟨j,r⟩ ⟨l,s⟩ h
  have e : root (j.val+1) r.val=root (l.val+1) s.val := by
    simpa [freq,mode] using h
  obtain ⟨ej,er⟩ := root_inj (by omega) (by omega) r.isLt s.isLt e
  obtain rfl : j=l := Fin.ext (by omega)
  obtain rfl : r=s := Fin.ext er
  rfl

theorem count_modes (k : ℕ) : Fintype.card (Index k)=k*(k+1)/2 := by
  rw [Fintype.card_sigma]
  simp only [Fintype.card_fin]
  rw [Fin.sum_univ_eq_sum_range (fun j => j+1)]
  have h := Finset.sum_range_id_mul_two k
  rw [sum_add_distrib,sum_const,card_range,nsmul_eq_mul,mul_one]
  cases k with
  | zero => simp
  | succ k =>
    simp only [Nat.add_one_sub_one] at h
    apply Nat.eq_div_of_mul_eq_right (by decide)
    nlinarith

def growth (j : ℕ) : ℝ := (1-radius j)⁻¹

theorem growth_pos {j : ℕ} (hj : 0 < j) : 0 < growth j := inv_pos.mpr (sub_pos.mpr (radius_lt hj))

theorem mode_real (j : ℕ) : mode j 0=(growth j:ℂ) := by simp [mode,root,growth]

theorem mode_bound {j : ℕ} (hj : 0 < j) (r : ℕ) : ‖mode j r‖ ≤ growth j := by
  have h := norm_sub_norm_le (1:ℂ) (root j r)
  rw [norm_one,norm_root hj] at h
  simp only [mode,growth,norm_inv]
  exact inv_anti₀ (sub_pos.mpr (radius_lt hj)) h

private theorem root_dist_strict {z : ℂ} (hz : ‖z‖ < 1) (hn : z≠(‖z‖:ℂ)) :
    1-‖z‖ < ‖1-z‖ := by
  have h := norm_sub_norm_le (1:ℂ) z
  rw [norm_one] at h
  apply lt_of_le_of_ne h
  intro eq
  have e := Complex.sq_norm_sub_sq_re z
  have d := Complex.sq_norm_sub_sq_re (1-z)
  simp only [sub_re,one_re,sub_im,one_im,zero_sub,neg_sq] at d
  rw [←eq] at d
  have hre : z.re=‖z‖ := by nlinarith
  have him : z.im=0 := by nlinarith [sq_nonneg z.im]
  apply hn
  exact Complex.ext (by simpa using hre) (by simpa using him)

theorem mode_strict {j r : ℕ} (hj : 0 < j) (hr : r < j) (hne : r≠0) :
    ‖mode j r‖ < growth j := by
  have hn : root j r≠(‖root j r‖:ℂ) := by
    rw [norm_root hj]
    intro h
    have e : root j r=root j 0 := by simpa [root] using h
    exact hne (root_inj hj hj hr hj e).2
  have h := root_dist_strict (by rw [norm_root hj];exact radius_lt hj) hn
  rw [norm_root hj] at h
  exact (show ‖(1-root j r)⁻¹‖ < (1-radius j)⁻¹ by
    rw [norm_inv];exact inv_strictAnti₀ (sub_pos.mpr (radius_lt hj)) h)

theorem growth_strict {j k : ℕ} (hj : 0 < j) (h : j < k) : growth j < growth k := by
  apply inv_strictAnti₀ (sub_pos.mpr (radius_lt (by omega : 0 < k)))
  linarith [radius_strict hj h]

end
end Conjectures.MarkedComposition
