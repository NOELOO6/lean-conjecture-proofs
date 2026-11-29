module

public import Mathlib.Data.Nat.Log
public import Mathlib.Tactic.Push
public import Mathlib.Tactic.Positivity

/-! # The right-to-left indexing of open dyadic blocks -/
@[expose] public section
namespace Conjectures.ReverseDoudna

def base (n : ℕ) := 2^Nat.log 2 n

/-- Reflect only the interior of each block; powers of two stay fixed. -/
def mirror (n : ℕ) := if n=0 ∨ n=base n then n else 3*base n-n

theorem base_pos (n : ℕ) : 0<base n := Nat.pow_pos (by decide)

theorem base_le {n : ℕ} (hn : 0<n) : base n ≤ n := Nat.pow_log_le_self _ hn.ne'

theorem upper (n : ℕ) : n < 2*base n := by
  simpa [base,pow_succ'] using Nat.lt_pow_succ_log_self (b:=2) (by decide) n

theorem base_eq {n d : ℕ} (h : 2^d ≤ n) (u : n < 2*2^d) : base n = 2^d := by
  have := Nat.log_eq_of_pow_le_of_lt_pow h (by simpa [pow_succ'] using u)
  simp [base,this]

theorem base_pow (d : ℕ) : base (2^d)=2^d := by simp [base,Nat.log_pow (by decide : 1<2)]

theorem mirror_pow (d : ℕ) : mirror (2^d)=2^d := by simp [mirror,base_pow]

theorem mirror_interior {n : ℕ} (hn : 0<n) (he : n≠base n) :
    base n<mirror n ∧ mirror n<2*base n := by
  have h₁ := base_le hn
  have h₂ := upper n
  simp only [mirror,hn.ne',he,or_self, ↓reduceIte]
  omega

theorem mirror_base (n : ℕ) : base (mirror n)=base n := by
  by_cases h : n=0 ∨ n=base n
  · simp [mirror,h]
  · push_neg at h
    have b := mirror_interior (Nat.pos_of_ne_zero h.1) h.2
    exact base_eq b.1.le b.2

theorem mirror_involutive (n : ℕ) : mirror (mirror n)=n := by
  by_cases h : n=0 ∨ n=base n
  · have e : mirror n=n := if_pos h
    rw [e,e]
  · push_neg at h
    have b := mirror_interior (Nat.pos_of_ne_zero h.1) h.2
    have pos := base_pos n
    have h0 : mirror n≠0 := by omega
    have hb : mirror n≠base (mirror n) := by rw [mirror_base]; omega
    rw [mirror,if_neg (not_or.mpr ⟨h0,hb⟩),mirror_base]
    rw [mirror,if_neg (not_or.mpr h)]
    have := upper n
    omega

theorem mirror_pos {n : ℕ} (hn : 0<n) : 0<mirror n := by
  by_cases h : n=base n
  · rw [mirror,if_pos (Or.inr h)]; exact hn
  · exact (base_pos _).trans (mirror_interior hn h).1

theorem mirror_lt_twice (n : ℕ) : mirror n<2*base n := by
  rw [← mirror_base n]
  exact upper _

theorem base_double {n : ℕ} (hn : 0<n) : base (2*n)=2*base n := by
  unfold base
  rw [Nat.mul_comm 2 n,Nat.log_mul_base (by decide) hn.ne',pow_succ']

theorem mirror_double (n : ℕ) : mirror (2*n)=2*mirror n := by
  rcases Nat.eq_zero_or_pos n with rfl|hn
  · decide
  have hd := base_double hn
  by_cases h : n=base n
  · have e : 2*n=base (2*n) := by omega
    rw [mirror,if_pos (Or.inr e),mirror,if_pos (Or.inr h)]
  · have hd' : 2*n≠base (2*n) := by omega
    rw [mirror,if_neg (not_or.mpr ⟨by omega,hd'⟩),mirror,if_neg (not_or.mpr ⟨hn.ne',h⟩),hd]
    omega

theorem mirror_odd {n : ℕ} (hn : n%2=1) : mirror n%2=1 := by
  by_contra! h
  have e : mirror n=2*(mirror n/2) := by omega
  have eq := congrArg mirror e
  rw [mirror_involutive,mirror_double] at eq
  omega

theorem base_even {n : ℕ} (hn : 2 ≤ n) : base n%2=0 := by
  have hd : 1 ≤ Nat.log 2 n := (Nat.le_log_iff_pow_le (by decide) (by omega)).mpr (by simpa using hn)
  obtain ⟨k,hk⟩ := Nat.exists_eq_succ_of_ne_zero (show Nat.log 2 n≠0 by omega)
  simp [base,hk,pow_succ]

theorem mirror_below {k d : ℕ} (hk : k<2^d) : mirror k<2^d := by
  rcases Nat.eq_zero_or_pos k with rfl|hp
  · simpa [mirror] using Nat.pow_pos (n:=d) (by decide : 0<2)
  · have he : Nat.log 2 k < d := Nat.log_lt_of_lt_pow hp.ne' hk
    exact (mirror_lt_twice k).trans_le (by
      rw [base,← pow_succ']
      exact Nat.pow_le_pow_right (by decide) he)

theorem parent_lt {t : ℕ} (ht : 0<t) (hi : t≠base t) : mirror (t-base t)<t := by
  have hb := base_le ht
  have hu := upper t
  have hk : t-base t<base t := by omega
  exact (mirror_below hk).trans_le hb

end Conjectures.ReverseDoudna
