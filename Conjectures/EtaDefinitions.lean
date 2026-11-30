import Mathlib.NumberTheory.ArithmeticFunction.Moebius
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring

namespace Conjectures.EtaRatio
open Finset

def curve (x y : ℕ) : ℤ := (x:ℤ)^3 - (x:ℤ)^2 - (y:ℤ)^2 - y

def totientInverse (k : ℕ) : ℤ :=
  ∑ d ∈ k.divisors, ArithmeticFunction.moebius d * (d : ℤ)

def originalSum (n : ℕ) : ℚ :=
  ((∑ y ∈ Icc 1 n, ∑ x ∈ Icc 1 n, totientInverse (Int.gcd (curve x y) (n:ℤ)) : ℤ) : ℚ) / n

theorem periodic_sum (f : ℕ → ℤ) (p : ℕ) (h : ∀ k, f (k+p) = f k) (a : ℕ) :
    ∑ i ∈ range (a*p), f i = a * ∑ i ∈ range p, f i := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [Nat.succ_mul, Nat.add_comm, sum_range_add, add_comm]
    simp_rw [show ∀ i, f (p+i) = f i by intro i; rw [Nat.add_comm, h]]
    rw [ih]
    push_cast
    ring

theorem shifted_sum (f : ℕ → ℤ) (n : ℕ) :
    ∑ i ∈ Icc 1 n, f i = ∑ i ∈ range n, f (1+i) := by
  have he : Icc 1 n = Ico 1 (n+1) := by ext i; simp
  rw [he, sum_Ico_eq_sum_range]
  simp [Nat.add_comm]

end Conjectures.EtaRatio
