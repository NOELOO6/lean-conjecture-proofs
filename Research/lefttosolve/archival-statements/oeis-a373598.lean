import Mathlib

/-!
# OEIS A373598

Antti Karttunen’s asymptotic mean for simultaneous divisibility by three. The mixed-radix digits of n become prime exponents. The second coordinate of jet is the arithmetic derivative of the encoded product, computed by the product rule.

Source: https://oeis.org/A373598.
-/

namespace OMA.S_oeis_a373598
open Finset
noncomputable section

def primeAt (i : ℕ) : ℕ := Nat.nth Nat.Prime i

theorem isPrime (i : ℕ) : (primeAt i).Prime :=
  Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime _

def prepend (p e : ℕ) (v : ℕ×ℕ) : ℕ×ℕ :=
  (p^e*v.1, e*p^(e-1)*v.1 + p^e*v.2)

def jet (i n : ℕ) : ℕ×ℕ :=
  if h : n=0 then (1,0) else
    prepend (primeAt i) (n % primeAt i) (jet (i+1) (n / primeAt i))
termination_by n
decreasing_by exact Nat.div_lt_self (by omega) (isPrime i).one_lt

def characteristic (n : ℕ) : ℝ := if 3 ∣ (jet 0 n).2 then 1 else 0

def joint (n : ℕ) : ℝ := if 3∣n then characteristic n else 0

def partialSum (f : ℕ → ℝ) (n : ℕ) : ℝ := ∑ j∈range n,f j

def average (f : ℕ → ℝ) (n : ℕ) : ℝ := partialSum f n/n

theorem main :
    Filter.Tendsto (average joint) Filter.atTop (nhds (1/18 : ℝ)) := by
  sorry

end
end OMA.S_oeis_a373598
