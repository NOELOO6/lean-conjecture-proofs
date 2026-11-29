import Mathlib.Tactic
import Mathlib.Data.Nat.Nth
import Mathlib.Topology.Instances.Real.Lemmas

/-! Definitions from the registered A072893 statement by @koolkao. -/
namespace Conjectures.Cloitre

open Filter Topology

/-- One step of the recurrence on consecutive pairs (c(k), c(k+1)) ↦ (c(k+1), c(k+2)). -/
def step (p : ℤ × ℤ) : ℤ × ℤ :=
  if (p.1 - p.2) % 2 = 0 then (p.2, (p.1 + p.2) / 2) else (p.2, p.2 - p.1)

/-- c(k) for the starting value x (meaningful for k >= 1): c(1) = 1, c(2) = x. -/
def c (x : ℤ) (k : ℕ) : ℤ := (step^[k - 1] (1, x)).1

/-- x is a term: x >= 1 and c(k) = 1 for all large k. -/
def InSeq (x : ℤ) : Prop := 1 ≤ x ∧ ∀ᶠ k in atTop, c x k = 1

/-- A072893(n), n >= 1: the n-th term. -/
noncomputable def a (n : ℕ) : ℕ := Nat.nth (fun m : ℕ => InSeq (m : ℤ)) (n - 1)

end Conjectures.Cloitre
