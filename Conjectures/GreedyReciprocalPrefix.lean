import Conjectures.GreedyReciprocalStep

/-! The first unit residual in A376055 and a recurrence for every subsequent unit step. -/

namespace Conjectures.GreedyReciprocal

/-- The greedy sum with the odd coefficient 2n+1 at step n, as in A376052. -/
noncomputable def S : ℕ → ℚ
  | 0 => 0
  | n + 1 =>
    S n + 1 / ((2 * ((n : ℚ) + 1) + 1) *
      (sInf {m : ℕ | 0 < m ∧ S n + 1 / ((2 * ((n : ℚ) + 1) + 1) * (m : ℚ)) < 1} : ℕ))

theorem S_step (n : ℕ) :
    S (n+1) = S n + 1 / (((2*(n+1)+1 : ℕ) : ℚ) * leastMultiplier (S n) (2*(n+1)+1)) := by
  simp only [S, leastMultiplier, Nat.cast_add, Nat.cast_mul, Nat.cast_one, Nat.cast_ofNat]

theorem computed_step (n a D : ℕ) (ha : 0 < a) (hD : 0 < D)
    (h : 1 - S n = (a : ℚ) / D) :
    1 - S (n+1) = (a : ℚ) / D -
      1 / (((2*(n+1)+1 : ℕ) : ℚ) * ((D / ((2*(n+1)+1)*a) + 1 : ℕ) : ℚ)) := by
  rw [S_step, multiplier_eq (S n) _ a D (by omega) ha hD h]
  linarith

private theorem residual_0 : 1 - S 0 = (1 : ℚ) / 1 := by
  norm_num [S]

private theorem residual_1 : 1 - S 1 = (2 : ℚ) / 3 := by
  rw [show 1 = 0+1 by decide, computed_step 0 1 1 (by decide) (by decide) residual_0]
  norm_num

private theorem residual_2 : 1 - S 2 = (7 : ℚ) / 15 := by
  rw [show 2 = 1+1 by decide, computed_step 1 2 3 (by decide) (by decide) residual_1]
  norm_num

private theorem residual_3 : 1 - S 3 = (34 : ℚ) / 105 := by
  rw [show 3 = 2+1 by decide, computed_step 2 7 15 (by decide) (by decide) residual_2]
  norm_num

private theorem residual_4 : 1 - S 4 = (67 : ℚ) / 315 := by
  rw [show 4 = 3+1 by decide, computed_step 3 34 105 (by decide) (by decide) residual_3]
  norm_num

private theorem residual_5 : 1 - S 5 = (422 : ℚ) / 3465 := by
  rw [show 5 = 4+1 by decide, computed_step 4 67 315 (by decide) (by decide) residual_4]
  norm_num

private theorem residual_6 : 1 - S 6 = (2021 : ℚ) / 45045 := by
  rw [show 6 = 5+1 by decide, computed_step 5 422 3465 (by decide) (by decide) residual_5]
  norm_num

private theorem residual_7 : 1 - S 7 = (1039 : ℚ) / 90090 := by
  rw [show 7 = 6+1 by decide, computed_step 6 2021 45045 (by decide) (by decide) residual_6]
  norm_num

private theorem residual_8 : 1 - S 8 = (1324 : ℚ) / 765765 := by
  rw [show 8 = 7+1 by decide, computed_step 7 1039 90090 (by decide) (by decide) residual_7]
  norm_num

private theorem residual_9 : 1 - S 9 = (14071 : ℚ) / 451035585 := by
  rw [show 9 = 8+1 by decide, computed_step 8 1324 765765 (by decide) (by decide) residual_8]
  norm_num

private theorem residual_10 : 1 - S 10 = (316 : ℚ) / 25508568085 := by
  rw [show 10 = 9+1 by decide, computed_step 9 14071 451035585 (by decide) (by decide) residual_9]
  norm_num

private theorem residual_11 : 1 - S 11 = (839 : ℚ) / 411827311870584610 := by
  rw [show 11 = 10+1 by decide, computed_step 10 316 25508568085 (by decide) (by decide) residual_10]
  norm_num

private theorem residual_12 : 1 - S 12 = (29 : ℚ) / 525058386770138717020639964850 := by
  rw [show 12 = 11+1 by decide, computed_step 11 839 411827311870584610 (by decide) (by decide) residual_11]
  norm_num

private theorem residual_13 : 1 - S 13 = (41 : ℚ) / 528134692562568161116953143877712480332943632586669596900 := by
  rw [show 13 = 12+1 by decide, computed_step 12 29 525058386770138717020639964850 (by decide) (by decide) residual_12]
  norm_num

private theorem residual_14 : 1 - S 14 = (349 : ℚ) / 2267693117789905604207315326366543773113615946806750184592188584359364943382168221068055512231683584106110224100 := by
  rw [show 14 = 13+1 by decide, computed_step 13 41 528134692562568161116953143877712480332943632586669596900 (by decide) (by decide) residual_13]
  norm_num

private theorem residual_15 : 1 - S 15 = (1 : ℚ) / 29707182251546484732330051742641208516065119792980965982393241917117259102624829625474696405819175864857712239861137448610204895307756550750172053868067482022465663116213160895538737385168224033696867289241069964777775 := by
  rw [show 15 = 14+1 by decide, computed_step 14 349 2267693117789905604207315326366543773113615946806750184592188584359364943382168221068055512231683584106110224100 (by decide) (by decide) residual_14]
  norm_num

theorem unit_at_fifteen : ∃ D : ℕ, 0 < D ∧ 1 - S 15 = 1 / (D : ℚ) := by
  exact ⟨29707182251546484732330051742641208516065119792980965982393241917117259102624829625474696405819175864857712239861137448610204895307756550750172053868067482022465663116213160895538737385168224033696867289241069964777775, by decide, residual_15⟩

theorem next_reciprocal_iff (n D : ℕ) (hD : 0 < D) (hs : 1-S n = 1/(D : ℚ)) :
    (∃ e : ℕ, 0 < e ∧ 1-S (n+1) = 1/(e : ℚ)) ↔ gap (2*(n+1)+1) D ∣ D^2 := by
  rw [S_step, residual_step (S n) _ D (by omega) hD hs]
  exact unit_iff D _ hD (gap_pos _ _ (by omega))

#print axioms unit_at_fifteen
#print axioms next_reciprocal_iff

end Conjectures.GreedyReciprocal
