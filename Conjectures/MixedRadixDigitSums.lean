module

public import Mathlib.Data.Nat.Prime.Nth
public import Mathlib.NumberTheory.Bertrand
public import Mathlib.Data.Nat.Squarefree
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity

/-! # Factorial and primorial digit systems with uniformly comparable radices -/
@[expose] public section
namespace Conjectures.MixedDigit
open Finset
noncomputable section

def width (r : ℕ → ℕ) (i : ℕ) : ℕ → ℕ
  | 0 => 1
  | k+1 => r i * width r (i+1) k

structure Radix where
  r : ℕ → ℕ
  lower : ∀ i, i+2 ≤ r i
  mono : Monotone r
  step_le : ∀ i, r (i+1) ≤ 2*r i
  factors : ∀ k p, p.Prime → (p ∣ width r 0 k ↔ p < r k)

theorem width_end (r : ℕ → ℕ) (i k : ℕ) :
    width r i (k+1)=width r i k*r (i+k) := by
  induction k generalizing i with
  | zero => simp [width]
  | succ k ih =>
    change r i*width r (i+1) (k+1)=r i*width r (i+1) k*r (i+(k+1))
    rw [ih,Nat.mul_assoc,show i+1+k=i+(k+1) by omega]

def weight (R : Radix) (k : ℕ) := width R.r 0 k

theorem weight_next (R : Radix) (k : ℕ) :
    weight R (k+1)=weight R k*R.r k := by simp [weight,width_end]

theorem radix_pos (R : Radix) (i : ℕ) : 0<R.r i := by have := R.lower i; omega

theorem width_pos (R : Radix) (i k : ℕ) : 0<width R.r i k := by
  induction k generalizing i with
  | zero => exact Nat.zero_lt_one
  | succ k ih => exact Nat.mul_pos (radix_pos _ _) (ih _)

def digitSum (R : Radix) (i n : ℕ) : ℕ :=
  if n=0 then 0 else n%R.r i + digitSum R (i+1) (n/R.r i)
termination_by n
decreasing_by exact Nat.div_lt_self (by omega) (by have := R.lower i; omega)

theorem digits_zero (R : Radix) (i : ℕ) : digitSum R i 0=0 := by rw [digitSum]; simp

theorem digits_step (R : Radix) (i n : ℕ) :
    digitSum R i n = n%R.r i + digitSum R (i+1) (n/R.r i) := by
  rw [digitSum]
  split
  · subst n; simp [digits_zero]
  · rfl

theorem split_digits (R : Radix) (i k q x : ℕ) (hx : x < width R.r i k) :
    digitSum R i (width R.r i k*q+x) = digitSum R i x+digitSum R (i+k) q := by
  induction k generalizing i q x with
  | zero =>
    have : x=0 := by simpa [width] using hx
    simp [this,width,digits_zero]
  | succ k ih =>
    have hp := radix_pos R i
    have hd : x / R.r i < width R.r (i+1) k :=
      (Nat.div_lt_iff_lt_mul hp).mpr (by simpa [width,mul_comm] using hx)
    rw [digits_step R i (width R.r i (k+1)*q+x),digits_step R i x]
    simp only [width,Nat.mul_assoc,Nat.mul_add_mod,Nat.mul_add_div hp]
    rw [ih (i+1) q _ hd,show i+1+k=i+(k+1) by omega]
    omega

theorem upper_sum (R : Radix) (i k n : ℕ) (hn : n<width R.r i k) :
    digitSum R i n ≤ k*R.r (i+k) := by
  induction k generalizing i n with
  | zero =>
    have : n=0 := by simpa [width] using hn
    simp [this,digits_zero]
  | succ k ih =>
    have hp := radix_pos R i
    have hd : n/R.r i < width R.r (i+1) k :=
      (Nat.div_lt_iff_lt_mul hp).mpr (by simpa [width,mul_comm] using hn)
    have b := ih (i+1) _ hd
    have hr := Nat.mod_lt n hp
    have hm := R.mono (show i ≤ i+(k+1) by omega)
    rw [show i+1+k=i+(k+1) by omega] at b
    rw [digits_step,Nat.succ_mul]
    omega

theorem digits_pos (R : Radix) (i n : ℕ) (hn : 0<n) : 0<digitSum R i n := by
  induction n using Nat.strong_induction_on generalizing i with
  | h n ih =>
    rw [digits_step]
    by_cases e : n/R.r i=0
    · have := Nat.mod_add_div n (R.r i)
      rw [e,mul_zero,add_zero] at this
      omega
    · have := ih _ (Nat.div_lt_self hn (by have := R.lower i; omega)) (i+1) (Nat.pos_of_ne_zero e)
      omega

theorem factorial_factors (k p : ℕ) (hp : p.Prime) :
    p∣width (fun i => i+2) 0 k ↔ p<k+2 := by
  induction k with
  | zero => simp [width,hp.not_dvd_one,show ¬p<2 by have := hp.two_le;omega]
  | succ k ih =>
    rw [width_end,hp.dvd_mul,ih,Nat.zero_add]
    constructor
    · rintro (h|h)
      · omega
      · have := Nat.le_of_dvd (by omega : 0<k+2) h; omega
    · intro h
      rcases lt_or_ge p (k+2) with lt|ge
      · exact Or.inl lt
      · have e : p=k+2 := by omega
        exact Or.inr (e ▸ dvd_refl _)

def factorialRadix : Radix where
  r i := i+2
  lower _ := le_rfl
  mono _ _ h := Nat.add_le_add_right h 2
  step_le i := by omega
  factors := factorial_factors

def primeAt (i : ℕ) := Nat.nth Nat.Prime i

theorem primeAt_prime (i : ℕ) : (primeAt i).Prime :=
  Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime i

theorem primeAt_strict : StrictMono primeAt :=
  fun _ _ h => (Nat.nth_lt_nth Nat.infinite_setOfPred_prime).mpr h

theorem primeAt_next {q i : ℕ} (hq : q.Prime) (h : primeAt i<q) : primeAt (i+1)≤q := by
  have eq : primeAt (Nat.count Nat.Prime q)=q := Nat.nth_count hq
  rw [← eq] at h ⊢
  exact primeAt_strict.monotone (primeAt_strict.lt_iff_lt.mp h)

theorem primorial_factors (k p : ℕ) (hp : p.Prime) :
    p∣width primeAt 0 k ↔ p<primeAt k := by
  induction k with
  | zero => simp [width,hp.not_dvd_one,primeAt,Nat.nth_prime_zero_eq_two,
      show ¬p<2 by have := hp.two_le;omega]
  | succ k ih =>
    rw [width_end,hp.dvd_mul,ih,Nat.zero_add,Nat.prime_dvd_prime_iff_eq hp (primeAt_prime _)]
    have hs : primeAt k < primeAt (k+1) := primeAt_strict (Nat.lt_succ_self k)
    constructor
    · rintro (lt|rfl) <;> omega
    · intro h
      rcases lt_trichotomy p (primeAt k) with h1|h1|h1
      · exact Or.inl h1
      · exact Or.inr h1
      · exact (Nat.not_le_of_lt h (primeAt_next hp h1)).elim

def primorialRadix : Radix where
  r := primeAt
  lower i := by
    induction i with
    | zero => simp [primeAt,Nat.nth_prime_zero_eq_two]
    | succ i ih => exact lt_of_le_of_lt ih (primeAt_strict (Nat.lt_succ_self i))
  mono := StrictMono.monotone primeAt_strict
  step_le i := by
    obtain ⟨p,hp,hi,hu⟩ := Nat.exists_prime_lt_and_le_two_mul (primeAt i) (primeAt_prime i).ne_zero
    exact (primeAt_next hp hi).trans hu
  factors := primorial_factors

end
end Conjectures.MixedDigit
