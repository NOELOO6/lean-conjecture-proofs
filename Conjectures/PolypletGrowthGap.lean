import Conjectures.PolypletGrowthTail
import Conjectures.PolypletWalks

/-! # The strict gap between the upper exponential growth constants of tree and unrestricted polyplets -/
namespace Conjectures.Polyplet
open Finset Filter
open scoped Topology
noncomputable section

theorem strict_growth_gap :
    limsup (rate (count true)) atTop < limsup (rate (count false)) atTop := by
  let L := limsup (rate (count false)) atTop
  have upper : atTop.IsBoundedUnder (· ≤ ·) (rate (count false)) := by
    refine ⟨81,?_⟩
    change ∀ᶠ n : ℕ in atTop, rate (count false) n ≤ 81
    filter_upwards [eventually_ge_atTop 1] with n hn
    change (count false n:ℝ)^(n⁻¹:ℝ) ≤ _
    have hh : (count false n:ℝ) ≤ (81:ℝ)^n := by exact_mod_cast count_bound n
    simpa [Real.pow_rpow_inv_natCast (by norm_num : (0:ℝ)≤81) (by omega : n≠0)] using
      (Real.rpow_le_rpow (by positivity) hh (by positivity : 0≤(n⁻¹:ℝ)))
  have hL : 1 ≤ L := by
    apply le_limsup_of_le upper
    intro y hy
    obtain ⟨N,hN⟩ := eventually_atTop.1 hy
    have pos : 0 < count false (N+1) := Finset.card_pos.mpr ((animals_nonempty _ (by omega)).image orbit)
    apply (Real.one_le_rpow (by exact_mod_cast pos : (1:ℝ) ≤ count false (N+1)) (by positivity : 0≤((N+1:ℕ)⁻¹:ℝ))).trans
    exact hN (N+1) (by omega)
  obtain ⟨b,hb⟩ := exists_nat_gt (2048*L)
  have hbpos : 0 < b := by exact_mod_cast (show (0:ℝ)<b by linarith)
  obtain ⟨S,R,hS,hSL,hLR,hgap⟩ := lower_positive (by linarith : 0<L) (9*b) b hb
  have hrate := eventually_lt_of_limsup_lt hLR upper
  have hA : ∀ᶠ n : ℕ in atTop, (count false n:ℝ) ≤ R^n := by
    filter_upwards [hrate,eventually_ge_atTop 1] with n hn hk
    change (count false n:ℝ)^(n⁻¹:ℝ) < R at hn
    have hp := pow_le_pow_left₀ (Real.rpow_nonneg (by positivity) _) hn.le n
    simpa [Real.rpow_inv_natCast_pow (by positivity : (0:ℝ)≤count false n) (by omega : n≠0)] using hp
  have hT := small_tree_tail (9*b) b rfl hbpos hS (hSL.trans hLR) hgap hA
  apply lt_of_le_of_lt (limsup_le_of_le ?_ ?_) hSL
  · apply Filter.IsBoundedUnder.isCoboundedUnder_flip (r:=(· ≥ ·))
    refine ⟨0, ?_⟩
    change ∀ᶠ n : ℕ in atTop, 0 ≤ rate (count true) n
    exact Eventually.of_forall fun n => Real.rpow_nonneg (Nat.cast_nonneg _) _
  · filter_upwards [hT,eventually_ge_atTop 1] with n hn hk
    change (count true n:ℝ)^(n⁻¹:ℝ) ≤ S
    simpa [Real.pow_rpow_inv_natCast hS.le (by omega : n≠0)] using
      (Real.rpow_le_rpow (by positivity) hn (by positivity : 0≤(n⁻¹:ℝ)))

#print axioms strict_growth_gap

end
end Conjectures.Polyplet
