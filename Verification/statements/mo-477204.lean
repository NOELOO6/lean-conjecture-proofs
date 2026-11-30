import Mathlib

namespace OMA.S_mo_477204
open Finset PowerSeries
open scoped PowerSeries.WithPiTopology
noncomputable section

def euler : PowerSeries ℤ := ∏' k : ℕ, (1 - X ^ (k+1))
def numerator (n : ℕ) : ℤ :=
  coeff n (X * (euler^2 * expand 11 (by decide) (euler^2)))

def curve (x y : ℕ) : ℤ := (x:ℤ)^3 - (x:ℤ)^2 - (y:ℤ)^2 - y

def weight (n : ℕ) (z : ℤ) : ℤ :=
  ∏ p ∈ n.primeFactors, if (p:ℤ) ∣ z then 1-(p:ℤ) else 1

def denominator (n : ℕ) : ℚ :=
  ((∑ x ∈ range n, ∑ y ∈ range n, weight n (curve x y) : ℤ) : ℚ) / n

def repair (n : ℕ) : ℕ :=
  if denominator n = 0 then 1 else ((numerator n : ℚ) / denominator n).den

theorem main : (numerator 361 = -19 ∧ denominator 361 = 0 ∧
    (¬ ∃ r : ℚ, r * denominator 361 = numerator 361) ∧
    Nat.Coprime 4 9 ∧ repair 4 = 2 ∧ repair 9 = 3 ∧ repair 36 = 3 ∧
    repair (4*9) ≠ repair 4 * repair 9) ∧
    ∀ a : ℕ, denominator (19^(a+1)) = 0 := by
  sorry

end
end OMA.S_mo_477204
