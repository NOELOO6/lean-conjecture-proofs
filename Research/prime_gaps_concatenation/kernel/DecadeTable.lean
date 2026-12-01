import Boundary

namespace Firoozbakht

/-- Prime counts at the decimal boundaries used in A006880, indexed by exponent. -/
def tabulated : ℕ → ℕ
  | 0 => 0
  | 1 => 4
  | 2 => 25
  | 3 => 168
  | 4 => 1229
  | 5 => 9592
  | 6 => 78498
  | 7 => 664579
  | 8 => 5761455
  | 9 => 50847534
  | 10 => 455052511
  | 11 => 4118054813
  | 12 => 37607912018
  | 13 => 346065536839
  | 14 => 3204941750802
  | 15 => 29844570422669
  | 16 => 279238341033925
  | _ => 0

def tabSlope (w : ℕ) : ℕ → R
  | 0 => 0
  | n+1 => gapRun w (n+1) (tabSlope w n) (tabulated (n+1) - max 1 (tabulated n))

theorem below_one : below 1 = 4 := by decide +kernel

theorem below_pos {e : ℕ} (h : 1 ≤ e) : 1 ≤ below e := by
  have hm : below 1 ≤ below e :=
    Nat.count_monotone _ (Nat.pow_le_pow_right (by decide : 0 < 10) h)
  rw [below_one] at hm
  omega

def CountInputs := ∀ e : ℕ, 2 ≤ e → e ≤ 16 → below e = tabulated e

theorem count_inputs_all (counts : CountInputs) {e : ℕ} (h : e ≤ 16) : below e = tabulated e := by
  match e with
  | 0 => decide +kernel
  | 1 => exact below_one
  | e+2 => exact counts _ (by omega) h

theorem tabSlope_spec (w : ℕ) (counts : CountInputs) {e : ℕ} (hlo : 1 ≤ e) (hhi : e ≤ 16) :
    (initial (below e) w).gap = tabSlope w e := by
  induction e with
  | zero => omega
  | succ e ih =>
    cases e with
    | zero =>
      rw [below_one]
      have h := initial_add 1 3 w (by decide)
      rw [show 1+3=4 by decide] at h
      rw [h,scan_gap_run (e:=1) (block_width (e:=0) (by decide +kernel : below 0 ≤ 1)
        (by rw [show 0+1=1 by decide,below_one])),block_length]
      rfl
    | succ e =>
      have lo : 1 ≤ e+1 := by omega
      have hi : e+1 ≤ 16 := by omega
      rw [boundary_transition (e+1) w (below_pos lo),ih lo hi]
      have cp := below_pos lo
      rw [count_inputs_all counts hi] at cp
      rw [count_inputs_all counts hi,count_inputs_all counts hhi]
      conv_rhs => rw [tabSlope,max_eq_right cp]

theorem decade_slopes (counts : CountInputs) :
    (initial 279238341033925 1).gap = 2 ∧ (initial 279238341033925 2).gap = 0 := by
  have h₁ := tabSlope_spec 1 counts (e:=16) (by decide) (by decide)
  have h₂ := tabSlope_spec 2 counts (e:=16) (by decide) (by decide)
  rw [counts 16 (by decide) (by decide)] at h₁ h₂
  exact ⟨h₁.trans (by decide +kernel),h₂.trans (by decide +kernel)⟩

end Firoozbakht
#print axioms Firoozbakht.decade_slopes
