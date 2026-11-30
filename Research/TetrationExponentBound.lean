import Mathlib

namespace TetrationExponentBound

/-- The two-logarithm rational specialization of Matveev's real multiplicative bound. -/
def TwoLogarithmEstimate : Prop := ∀ a A c C : ℕ, 2 ≤ a → 2 ≤ c →
  c^C < a^A →
  -(10^10 : ℝ) * (1 + Real.log (max A C : ℕ)) * Real.log a * Real.log c <
    Real.log (((a:ℝ)^A - (c:ℝ)^C) / (c:ℝ)^C)

theorem log_upper {x k : ℕ} (hx : 0 < x) (bound : x ≤ 2^k) :
    Real.log (x : ℝ) ≤ k := by
  have h : (x : ℝ) ≤ (2:ℝ)^k := by exact_mod_cast bound
  have hh := Real.log_le_log (by exact_mod_cast hx : (0:ℝ)<x) h
  rw [Real.log_pow] at hh
  exact hh.trans (by nlinarith [Real.log_two_lt_d9, show 0 ≤ (k:ℝ) by positivity])

set_option maxRecDepth 8192 in
theorem growing : ∀ j : ℕ, 58 ≤ j →
    24 + 10^10 * (2*j+2) * (2*j+3) < 2^j := by
  intro j hj
  induction j, hj using Nat.le_induction with
  | base => decide
  | succ j hj ih =>
    rw [pow_succ]
    have hd : 24 + 10^10 * (2*(j+1)+2) * (2*(j+1)+3) ≤
         2*(24+10^10*(2*j+2)*(2*j+3)) := by nlinarith
    exact hd.trans_lt ((Nat.mul_lt_mul_of_pos_left ih (by decide : 0 < 2)).trans_eq (Nat.mul_comm _ _))

theorem low_linear : ∀ j : ℕ, 2 ≤ j → j+2 ≤ 2^j := by
  intro j hj
  induction j, hj using Nat.le_induction with
  | base => decide
  | succ j hj ih => rw [pow_succ]; omega

theorem just_algebra {z L d C : ℝ} (hl : 0 < L) (lo : -z*L < d-C*L) (hi : d ≤ 24*L) :
    C < 24+z := by
  apply (mul_lt_mul_iff_left₀ hl).mp
  linarith only [lo, hi]

theorem ordered (estimate : TwoLogarithmEstimate) (a A c C : ℕ)
    (ha : 2 ≤ a) (hA : a ≤ A) (hc : 2 ≤ c) (hC : c ≤ C)
    (hne : c^C < a^A) (gap : a^A ≤ c^C+16777212) :
    A ≤ 2^65 ∧ C ≤ 2^65 := by
  let j := Nat.log 2 C
  have pos : 0 < c^C := pow_pos (by omega) _
  have cl : 2^j ≤ C := Nat.pow_log_le_self _ (by omega)
  have ch : C < 2^(j+1) := Nat.lt_pow_succ_log_self (by decide) _
  have cap : 2^A ≤ 2^(24+(j+1)*C) := calc
    2^A ≤ a^A := Nat.pow_le_pow_left ha _
    _ ≤ 2^24*c^C := by omega
    _ ≤ 2^24*(2^(j+1))^C :=
      Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) _)
    _ = _ := by rw [←pow_mul,←pow_add]
  have ab : A ≤ 24+(j+1)*C := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp cap
  have csmall : j<58 := by
    by_contra! big
    have lc := low_linear j (by omega)
    have clarge : 24 ≤ C := by omega
    have ac : A ≤ C*C := by
      have h := Nat.mul_le_mul_right C (show j+2 ≤ C by omega)
      nlinarith
    have mx : max A C ≤ 2^(2*j+2) := by
      have sq := Nat.mul_le_mul ch.le ch.le
      rw [←pow_add] at sq
      have id : j+1+(j+1)=2*j+2 := by omega
      rw [id] at sq
      exact max_le (ac.trans sq) (by nlinarith)
    have la := log_upper (x:=a) (by omega) ((hA.trans (le_max_left _ _)).trans mx)
    have lm := log_upper (x:=max A C) (by omega) mx
    have rp : (0:ℝ)<(c:ℝ)^C := by positivity
    have hd : (0:ℝ)<(a:ℝ)^A-(c:ℝ)^C := sub_pos.mpr (by exact_mod_cast hne)
    have logc : 0 < Real.log (c:ℝ) := Real.log_pos (by exact_mod_cast (show 1<c by omega))
    have dcap : (a:ℝ)^A-(c:ℝ)^C ≤ (c:ℝ)^24 := by
      have hg : (a:ℝ)^A ≤ (c:ℝ)^C + 16777212 := by exact_mod_cast gap
      have hh : (2:ℝ)^24 ≤ (c:ℝ)^24 := by gcongr <;> exact_mod_cast hc
      linarith
    have ld := Real.log_le_log hd dcap
    rw [Real.log_pow] at ld
    have m := estimate a A c C ha hc hne
    rw [Real.log_div hd.ne' rp.ne', Real.log_pow] at m
    have me : (C:ℝ) < 24+(10^10:ℝ)*(1+Real.log (max A C : ℕ))*Real.log a := by
      apply just_algebra logc (d:=Real.log ((a:ℝ)^A-(c:ℝ)^C))
      · convert m using 1 <;> ring
      · exact_mod_cast ld
    have la0 : 0 ≤ Real.log (a:ℝ) := Real.log_nonneg (by exact_mod_cast (show 1≤a by omega))
    have la' : Real.log (a:ℝ) ≤ 2*(j:ℝ)+2 := by exact_mod_cast la
    have lm' : Real.log (max A C : ℕ) ≤ 2*(j:ℝ)+2 := by exact_mod_cast lm
    have mr : (10^10:ℝ)*(1+Real.log (max A C : ℕ))*Real.log a ≤ 10^10*(2*(j:ℝ)+3)*(2*(j:ℝ)+2) := by
      apply mul_le_mul _ la' la0 (by positivity)
      exact mul_le_mul_of_nonneg_left (by linarith only [lm']) (by positivity)
    have up : C < 24+10^10*(2*j+2)*(2*j+3) := by
      exact_mod_cast (show (C:ℝ) < 24+10^10*(2*j+2)*(2*j+3) by nlinarith)
    have := growing j big
    omega
  have c58 : C < 2^58 := ch.trans_le (Nat.pow_le_pow_right (by decide) (by omega))
  have small : A ≤ 24+58*C := ab.trans (Nat.add_le_add_left (Nat.mul_le_mul_right C (by omega)) _)
  constructor <;> omega

theorem exponent_bound (estimate : TwoLogarithmEstimate) :
    ∀ a A b B : ℕ, 2 ≤ a → a ≤ A → 2 ≤ b → b ≤ B →
    a^A ≠ b^B → Nat.dist (a^A) (b^B) ≤ 16777212 → A ≤ 2^65 ∧ B ≤ 2^65 := by
  intro a A b B ha hA hb hB ne near
  rcases lt_or_gt_of_ne ne with lt|gt
  · rw [Nat.dist_comm, Nat.dist_eq_sub_of_le_right lt.le] at near
    exact (ordered estimate b B a A hb hB ha hA lt (by omega)).symm
  · rw [Nat.dist_eq_sub_of_le_right gt.le] at near
    exact ordered estimate a A b B ha hA hb hB gt (by omega)

end TetrationExponentBound
