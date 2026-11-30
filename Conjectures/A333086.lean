import Mathlib

/-!
# OEIS A333086: primes in the primitive rows of the Wythoff array

A333086 retains the prime entries in each row of A333028, the array of all
primitive Wythoff rows, in their original order. The OEIS comment gives the
unique prime representation and conjectures that each of these rows is infinite.
The row index below is the original positive Wythoff row index. The column
index c starts at zero and represents the source's positive index k = c + 1.

Source: https://oeis.org/A333086 and https://oeis.org/A333028
Credit: @NOELOO6
-/
namespace Conjectures.WythoffPrimeRows

/-- Entry at row n and at source column c + 1. -/
noncomputable def entry (n c : ℕ) : ℕ :=
  Nat.fib (c + 2) * ⌊(n : ℝ) * ((1 + Real.sqrt 5) / 2)⌋₊ + (n - 1) * Nat.fib (c + 1)

/-- A333028 retains precisely rows with coprime adjacent entries. -/
def IsPrimitive (n : ℕ) : Prop := ∀ c : ℕ, (entry n c).Coprime (entry n (c + 1))

/-- Every prime has a unique Wythoff representation and each retained row
contains infinitely many primes. -/
def claim : Prop :=
    (∀ p : ℕ, Nat.Prime p → ∃! index : ℕ × ℕ, 0 < index.1 ∧ entry index.1 index.2 = p) ∧
    (∀ n : ℕ, 0 < n → IsPrimitive n → Set.Infinite {c : ℕ | Nat.Prime (entry n c)})

end Conjectures.WythoffPrimeRows

/-!
Nicol's 1999 coprime composite Fibonacci sequence, aligned with the
primitive Wythoff row for his pair. The covering-step proof and floor
argument adapt the A360377 disproof in LeftToSolve PR #87775.
The primes, residues, covering period and witness here are Nicol's case.
https://doi.org/10.37236/1476
-/
namespace Conjectures.WythoffPrimeRows.Nicol

def nicol (k : ℕ) : ℕ := Nat.fib k * 407389224418 + Nat.fib (k + 1) * 76343678551

lemma nicol_step (p j r q : ℕ) (h1 : p ∣ nicol r) (h2 : p ∣ Nat.fib (j + 1)) :
    p ∣ nicol (r + (j + 1) * q) := by
  induction q with
  | zero => simpa using h1
  | succ q ih =>
    rw [show r + (j + 1) * (q + 1) = r + (j + 1) * q + j + 1 by ring]
    generalize r + (j + 1) * q = x at ih ⊢
    have e : nicol (x + j + 1) = Nat.fib j * nicol x + Nat.fib (j + 1) * nicol (x + 1) := by
      unfold nicol
      rw [Nat.fib_add x j, show x + j + 1 + 1 = x + 1 + j + 1 by ring, Nat.fib_add (x + 1) j]
      ring
    rw [e]
    exact dvd_add (ih.mul_left _) (h2.mul_right _)

lemma nicol_use (k p m r : ℕ) (hk : k % m = r)
    (h : 1 < p ∧ p ≤ 5779 ∧ 0 < m ∧ p ∣ nicol r ∧ p ∣ Nat.fib m) :
    ∃ p, 1 < p ∧ p ≤ 5779 ∧ p ∣ nicol k := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  obtain ⟨j, rfl⟩ : ∃ j, m = j + 1 := ⟨m - 1, by omega⟩
  have := nicol_step p j r (k / (j + 1)) h4 h5
  rw [← hk, Nat.mod_add_div] at this
  exact ⟨p, h1, h2, this⟩

lemma nicol_cover (k : ℕ) : ∃ p, 1 < p ∧ p ≤ 5779 ∧ p ∣ nicol k := by
  have h : ∀ r < 2160, r % 4 = 2 ∨ r % 3 = 2 ∨ r % 5 = 2 ∨ r % 8 = 0 ∨
      r % 9 = 4 ∨ r % 10 = 9 ∨ r % 16 = 4 ∨ r % 18 = 7 ∨
      r % 15 = 6 ∨ r % 24 = 4 ∨ r % 27 = 10 ∨ r % 30 = 15 ∨
      r % 48 = 12 ∨ r % 27 = 1 ∨ r % 20 = 13 ∨ r % 54 = 19 ∨
      r % 60 = 3 := by
    decide +kernel
  rcases h (k % 2160) (Nat.mod_lt _ (by norm_num)) with
    h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h
  · exact nicol_use k 3 4 2 (by omega) (by norm_num [nicol, Nat.dvd_iff_mod_eq_zero])
  · exact nicol_use k 2 3 2 (by omega) (by norm_num [nicol, Nat.dvd_iff_mod_eq_zero])
  · exact nicol_use k 5 5 2 (by omega) (by norm_num [nicol, Nat.dvd_iff_mod_eq_zero])
  · exact nicol_use k 7 8 0 (by omega) (by norm_num [nicol, Nat.dvd_iff_mod_eq_zero])
  · exact nicol_use k 17 9 4 (by omega) (by norm_num [nicol, Nat.dvd_iff_mod_eq_zero])
  · exact nicol_use k 11 10 9 (by omega) (by norm_num [nicol, Nat.dvd_iff_mod_eq_zero])
  · exact nicol_use k 47 16 4 (by omega) (by norm_num [nicol, Nat.dvd_iff_mod_eq_zero])
  · exact nicol_use k 19 18 7 (by omega) (by norm_num [nicol, Nat.dvd_iff_mod_eq_zero])
  · exact nicol_use k 61 15 6 (by omega) (by norm_num [nicol, Nat.dvd_iff_mod_eq_zero])
  · exact nicol_use k 23 24 4 (by omega) (by norm_num [nicol, Nat.dvd_iff_mod_eq_zero])
  · exact nicol_use k 53 27 10 (by omega) (by norm_num [nicol, Nat.dvd_iff_mod_eq_zero])
  · exact nicol_use k 31 30 15 (by omega) (by norm_num [nicol, Nat.dvd_iff_mod_eq_zero])
  · exact nicol_use k 1103 48 12 (by omega) (by norm_num [nicol, Nat.dvd_iff_mod_eq_zero])
  · exact nicol_use k 109 27 1 (by omega) (by norm_num [nicol, Nat.dvd_iff_mod_eq_zero])
  · exact nicol_use k 41 20 13 (by omega) (by norm_num [nicol, Nat.dvd_iff_mod_eq_zero])
  · exact nicol_use k 5779 54 19 (by omega) (by norm_num [nicol, Nat.dvd_iff_mod_eq_zero])
  · exact nicol_use k 2521 60 3 (by omega) (by norm_num [nicol, Nat.dvd_iff_mod_eq_zero])

lemma nicol_coprime (k : ℕ) : Nat.Coprime (nicol k) (nicol (k + 1)) := by
  induction k with
  | zero =>
    unfold Nat.Coprime nicol
    norm_num
  | succ k ih =>
    have h : nicol (k + 1 + 1) = nicol k + nicol (k + 1) := by
      have a : Nat.fib (k + 1 + 1) = Nat.fib k + Nat.fib (k + 1) := Nat.fib_add_two
      have b : Nat.fib (k + 1 + 1 + 1) = Nat.fib (k + 1) + Nat.fib (k + 1 + 1) := Nat.fib_add_two
      unfold nicol
      rw [b, a]
      ring
    rw [h, Nat.coprime_add_self_right]
    exact ih.symm

lemma nicol_floor :
    ⌊((nicol 56 + 1 : ℕ) : ℝ) * ((1 + Real.sqrt 5) / 2)⌋₊ = nicol 57 := by
  have s : Real.sqrt (5 * ((nicol 56 + 1 : ℕ) : ℝ) ^ 2)
      = Real.sqrt 5 * ((nicol 56 + 1 : ℕ) : ℝ) := by
    rw [Real.sqrt_mul (by norm_num), Real.sqrt_sq (Nat.cast_nonneg _)]
  have l : 2 * (nicol 57 : ℝ) - ((nicol 56 + 1 : ℕ) : ℝ)
      ≤ Real.sqrt (5 * ((nicol 56 + 1 : ℕ) : ℝ) ^ 2) :=
    (le_abs_self _).trans (Real.abs_le_sqrt (by norm_num [nicol]))
  have u : Real.sqrt (5 * ((nicol 56 + 1 : ℕ) : ℝ) ^ 2)
      < 2 * (nicol 57 : ℝ) + 2 - ((nicol 56 + 1 : ℕ) : ℝ) :=
    (Real.sqrt_lt' (by norm_num [nicol])).2 (by norm_num [nicol])
  rw [s] at l u
  rw [Nat.floor_eq_iff (by positivity)]
  constructor <;> linarith

lemma nicol_entry (c : ℕ) : Conjectures.WythoffPrimeRows.entry (nicol 56 + 1) c = nicol (c + 58) := by
  have a : Nat.fib (c + 58) = Nat.fib (c + 1) * Nat.fib 56 + Nat.fib (c + 2) * Nat.fib 57 :=
    Nat.fib_add (c + 1) 56
  have b : Nat.fib (c + 58 + 1) = Nat.fib (c + 1) * Nat.fib 57 + Nat.fib (c + 2) * Nat.fib 58 :=
    Nat.fib_add (c + 1) 57
  unfold Conjectures.WythoffPrimeRows.entry
  rw [nicol_floor, Nat.add_sub_cancel]
  unfold nicol
  rw [a, b]
  simp only [Nat.reduceAdd]
  ring

/-- The specified one-based Wythoff row survives the primitive-row filter. -/
theorem witness_primitive : IsPrimitive (nicol 56 + 1) := by
    intro c
    rw [nicol_entry, nicol_entry]
    exact nicol_coprime (c + 58)

/-- No entry of the retained row is prime. -/
theorem witness_primefree (c : ℕ) : ¬Nat.Prime (entry (nicol 56 + 1) c) := by
  intro hc
  rw [nicol_entry] at hc
  obtain ⟨p, h1, h2, h3⟩ := nicol_cover (c + 58)
  have big : 5779 < nicol (c + 58) := by
    have : 1 ≤ Nat.fib (c + 58 + 1) := Nat.fib_pos.2 (by omega)
    unfold nicol
    omega
  rcases hc.eq_one_or_self_of_dvd p h3 with h | h
  · omega
  · omega

end Conjectures.WythoffPrimeRows.Nicol

namespace Conjectures.WythoffPrimeRows
theorem disproof : ¬claim := by
  intro h
  obtain ⟨c,hc⟩ := (h.2 _ (Nat.succ_pos _) Nicol.witness_primitive).nonempty
  exact Nicol.witness_primefree c hc
end Conjectures.WythoffPrimeRows
