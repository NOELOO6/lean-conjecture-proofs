import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.Linarith
namespace FiroozCert

def treeProd (f : ℕ → ℕ) : ℕ → ℕ → ℕ
  | 0,j => f j
  | d+1,j => treeProd f d (2*j) * treeProd f d (2*j+1)

theorem leaf_dvd (f : ℕ → ℕ) (k d j : ℕ) (lo : j*2^d≤k) (hi : k<(j+1)*2^d) :
    f k ∣ treeProd f d j := by
  induction d generalizing j with
  | zero =>
    simp only [pow_zero,mul_one] at lo hi
    have e : j=k := by omega
    subst j; exact dvd_refl _
  | succ d ih =>
    rw [treeProd,pow_succ] at *
    by_cases h : k<(2*j+1)*2^d
    · apply dvd_mul_of_dvd_left
      apply ih <;> nlinarith
    · apply dvd_mul_of_dvd_right
      apply ih <;> nlinarith

end FiroozCert
