import Mathlib

namespace TetrationSpeed

def tower (m : ℕ) : ℕ → ℕ
  | 0 => 1
  | b + 1 => m ^ tower m b

def gap (m b : ℕ) := tower m (b+1) - tower m b

theorem tower_growth {m : ℕ} (hm : 1 < m) (b : ℕ) : tower m b < tower m (b+1) := by
  induction b with
  | zero => simpa [tower] using hm
  | succ b ih => exact Nat.pow_lt_pow_right hm ih

theorem gap_pos {m : ℕ} (hm : 1 < m) (b : ℕ) : 0 < gap m b :=
  Nat.sub_pos_of_lt (tower_growth hm b)

theorem gap_next {m : ℕ} (hm : 1 < m) (b : ℕ) :
    gap m (b+1) = m ^ tower m b * (m ^ gap m b - 1) := by
  have ha : tower m b + gap m b = tower m (b+1) := by
    have h := tower_growth hm b
    unfold gap
    omega
  change m ^ tower m (b+1) - m ^ tower m b = _
  rw [← ha, pow_add, Nat.mul_sub_left_distrib, Nat.mul_one]

theorem quartic_mod {k : ℕ} (hk : ¬ 5 ∣ k) : 5 ∣ k ^ 4 - 1 := by
  have hk' : k % 5 ≠ 0 := fun e => hk (Nat.dvd_of_mod_eq_zero e)
  have hmod : k ^ 4 % 5 = 1 := by
    rw [Nat.pow_mod]
    have hlt := Nat.mod_lt k (by decide : 0 < 5)
    generalize hr : k % 5 = r at *
    interval_cases r <;> norm_num at *
  omega

theorem slope_five {m : ℕ} (hm : 1 < m) (h5 : ¬ 5 ∣ m) (b : ℕ) :
    padicValNat 5 (gap m (b+1)) ≤ padicValNat 5 (gap m b) + padicValNat 5 (m^4-1) := by
  letI : Fact (Nat.Prime 5) := ⟨by decide⟩
  have hg : 0 < gap m b := gap_pos hm b
  have hp : 1 < m ^ gap m b := Nat.one_lt_pow hg.ne' hm
  have h4 : 1 < m^4 := Nat.one_lt_pow (by decide) hm
  have h4pow : 1 < (m^4) ^ gap m b := Nat.one_lt_pow hg.ne' h4
  have hunit : ¬ 5 ∣ m ^ tower m b := fun h => h5 ((by decide : Nat.Prime 5).dvd_of_dvd_pow h)
  have hunit4 : ¬ 5 ∣ m ^ 4 := fun h => h5 ((by decide : Nat.Prime 5).dvd_of_dvd_pow h)
  have hlte := padicValNat.pow_sub_pow (p := 5) (by decide : Odd 5) h4 (quartic_mod h5) hunit4 hg.ne'
  simp only [one_pow] at hlte
  have hdiv : m ^ gap m b - 1 ∣ (m^4) ^ gap m b - 1 := by
    have h := nat_sub_dvd_pow_sub_pow (m ^ gap m b) 1 4
    simpa only [one_pow, ← pow_mul, Nat.mul_comm (gap m b) 4] using h
  have hle : padicValNat 5 (m^gap m b - 1) ≤ padicValNat 5 ((m^4)^gap m b - 1) :=
    (padicValNat_dvd_iff_le (by omega)).mp (pow_padicValNat_dvd.trans hdiv)
  rw [gap_next hm b, padicValNat.mul (pow_ne_zero _ (by omega)) (by omega),
    padicValNat.eq_zero_of_not_dvd hunit, zero_add]
  omega

theorem slope_le {f g : ℕ → ℕ} {n C B : ℕ} (hfg : ∀ i, f i ≤ g i)
    (hf : ∀ i ≥ B, f (i+1) = f i+n) (hg : ∀ i, g (i+1) ≤ g i+C) : n ≤ C := by
  have F (t : ℕ) : f (B+t) = f B+t*n := by
    induction t with
    | zero => simp
    | succ t ih =>
      rw [← Nat.add_assoc, hf (B+t) (by omega), ih, Nat.succ_mul]
      omega
  have G (t : ℕ) : g (B+t) ≤ g B+t*C := by
    induction t with
    | zero => simp
    | succ t ih =>
      rw [← Nat.add_assoc, Nat.succ_mul]
      have h := hg (B+t)
      omega
  by_contra! h
  let t := g B+1
  have hgap := Nat.mul_le_mul_left t (show C+1 ≤ n by omega)
  rw [Nat.mul_add, Nat.mul_one] at hgap
  have hval := hfg (B+t)
  rw [F] at hval
  have hub := G t
  dsimp [t] at *
  omega

end TetrationSpeed
