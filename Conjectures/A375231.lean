/-
A counterexample to the checkerboard permanent

Does the permanent of Spezia’s checkerboard matrix reproduce the proposed sequence at
every size?

At n = 2, Spezia’s sequence has value 3. The proposed two-by-two matrix has four entries
equal to 1, giving permanent 2. The term table and the defining even-index formula agree
at this witness. The Lean proof uses Mathlib’s matrix permanent and covers any sequence
with value 3 at index 2.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A375231.md
-/

import Mathlib.LinearAlgebra.Matrix.Permanent
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.FinCases

/-! # Spezia's checkerboard permanent conjecture

At n=2 the two-by-two matrix consists entirely of ones, so its permanent
is 2. Both the displayed terms of A375231 and its even-index formula give
3. This witness is unaffected by the discrepancy at n=1 between the
displayed terms and the odd-index formula.
-/

namespace A375231
open Finset

def balanced (n : ℕ) : ℕ := ∑ k ∈ range (n+1), (n.descFactorial k)^2

def adjacent : ℕ → ℕ
  | 0 => 1
  | n+1 => (n+1)*(n+2)*adjacent n+1

def a (n : ℕ) : ℕ :=
  if n%2=0 then adjacent (n/2) else balanced ((n+1)/2)

def checker (n : ℕ) : Matrix (Fin n) (Fin n) ℕ :=
  fun i j => if i=j ∨ (i.val+j.val)%2=1 then 1 else 0

theorem permanent_two : (checker 2).permanent=2 := by
  have entries (i j : Fin 2) : checker 2 i j=1 := by fin_cases i <;> fin_cases j <;> decide
  simp [Matrix.permanent,entries,Fintype.card_perm]

theorem witness : a 2=3 ∧ (checker 2).permanent=2 := ⟨by decide,permanent_two⟩

theorem disproof : ¬ ∀ n, a n=(checker n).permanent := by
  intro h
  have h2 := h 2
  rw [witness.1,witness.2] at h2
  contradiction

theorem disproof_of_second_term {s : ℕ → ℕ} (hs : s 2=3) :
    ¬ ∀ n, s n=(checker n).permanent := by
  intro h
  have h2 := h 2
  rw [hs,permanent_two] at h2
  contradiction

#print axioms disproof
#print axioms disproof_of_second_term
end A375231
