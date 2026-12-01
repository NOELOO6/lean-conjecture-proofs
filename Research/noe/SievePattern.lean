import FiniteCount
import Mathlib.Data.Nat.Bitwise
import Mathlib.Tactic.Linarith

open Nat
namespace NoeDyadic.FiniteCheck
namespace Sieve

/-- The mask has a set bit at the first 2^h nonnegative multiples of p. -/
def pattern (p : ℕ) : ℕ → ℕ
  | 0 => 1
  | h+1 => let a := pattern p h; a ||| (a <<< (p*2^h))

theorem pattern_spec {p : ℕ} (hp : 0 < p) (h i : ℕ) :
    (pattern p h).testBit i ↔ p ∣ i ∧ i < p*2^h := by
  induction h generalizing i with
  | zero =>
    simp only [pattern, pow_zero, mul_one]
    rw [show (1:ℕ).testBit i = decide (i=0) by cases i <;> simp [Nat.testBit_succ]]
    simp only [decide_eq_true_eq]
    constructor
    · rintro rfl; exact ⟨dvd_zero _,hp⟩
    · rintro ⟨hd,hs⟩
      by_contra hn
      exact hs.not_ge (Nat.le_of_dvd (by omega) hd)
  | succ h ih =>
    let t := p*2^h
    have dt : p ∣ t := dvd_mul_right _ _
    have ht : p*2^(h+1) = t+t := by simp [t,pow_succ]; ring
    simp only [pattern,Nat.testBit_or,Nat.testBit_shiftLeft,Bool.or_eq_true,
      Bool.and_eq_true,decide_eq_true_eq,ih,ht]
    change (p ∣ i ∧ i < t) ∨ (t ≤ i ∧ p ∣ i-t ∧ i-t < t) ↔ _
    by_cases small : i < t
    · constructor
      · rintro (a|a)
        · exact ⟨a.1,by omega⟩
        · omega
      · rintro ⟨hd,_⟩; exact Or.inl ⟨hd,small⟩
    · have le : t ≤ i := by omega
      have eq : i = (i-t)+t := by omega
      constructor
      · rintro (a|a)
        · omega
        · refine ⟨?_,by omega⟩; rw [eq]; exact dvd_add a.2.1 dt
      · rintro ⟨hd,hh⟩
        exact Or.inr ⟨le,Nat.dvd_sub hd dt,by omega⟩

abbrev Row := ℕ × ℕ
def marks (base : ℕ) : List Row → ℕ
  | [] => 0
  | (p,h)::xs => (pattern p h >>> (base%p)) ||| marks base xs

theorem marks_spec (xs : List Row) (valid : ∀ r ∈ xs, 0 < r.1 ∧ 2048+r.1 ≤ r.1*2^r.2)
    (base i : ℕ) (hi : i < 2048) : (marks base xs).testBit i ↔ ∃ r ∈ xs, r.1 ∣ base+i := by
  induction xs with
  | nil => simp [marks]
  | cons r rs ih =>
    obtain ⟨p,h⟩ := r
    obtain ⟨hp,cap⟩ := valid (p,h) (by simp)
    change 0<p at hp
    change 2048+p ≤ p*2^h at cap
    have bound := Nat.mod_lt base hp
    have equiv : p ∣ base%p+i ↔ p ∣ base+i := by
      rw [Nat.dvd_iff_mod_eq_zero,Nat.dvd_iff_mod_eq_zero,Nat.mod_add_mod]
    simp only [marks,Nat.testBit_or,Bool.or_eq_true,Nat.testBit_shiftRight,
      pattern_spec hp,ih (fun r hr => valid r (by simp [hr]))]
    have fits : base%p+i < p*2^h := by omega
    simp [fits,equiv]

def countBits (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => countBits x k + (x.testBit k).toNat

theorem countBits_add (x a b : ℕ) :
    countBits x (a+b) = countBits x a + countBits (x >>> a) b := by
  induction b with
  | zero => simp [countBits]
  | succ b ih =>
    rw [Nat.add_succ,countBits,countBits,ih,Nat.testBit_shiftRight,Nat.add_assoc]

theorem lowByte (x : ℕ) : countBits (x%256) 8 = countBits x 8 := by
  have aux (k : ℕ) (hk : k≤8) : countBits (x%2^8) k = countBits x k := by
    induction k with
    | zero => rfl
    | succ k ih => rw [countBits,countBits,ih (by omega),Nat.testBit_mod_two_pow]; simp [show k<8 by omega]
  exact aux 8 le_rfl


end Sieve
end NoeDyadic.FiniteCheck
