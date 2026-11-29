/-
The records of the four-square balance gap

Where are the strict records of the gap between the best balanced four-square
representation and its elementary lower bound?

Write n as four squares of nonnegative integers and minimize the largest coordinate,
M(n). Nenad Micic conjectured that the positions of the strict records of M(n) −
ceil(√n/2) are exactly 1, 11, 53 and the three chains 96·4ᵏ, 224·4ᵏ, 2816·4ᵏ for k ≥ 0.
His retained scan checked all n below one billion. The Lean theorem proves the
classification for every positive integer.

For n ≥ 18 with 8 ∤ n, let t = floor(√(n/2)). Choose t or t + 1 with the parity that
makes the complement an admissible sum of three squares. Each remaining coordinate is at
most t + 1. For 8 ∣ n, every representation has four even coordinates, giving M(n) =
2M(n/4).

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A396760.md
-/

module

public import Conjectures.FourSquareDefinition
public import Conjectures.LegendreThreeSquare

/-! # A396760. Micic's four-square balance records

For each positive n minimize the largest coordinate among all four-square
representations of n. Subtract the lower bound ceil(sqrt(n/4)). The
strict record positions are the three isolated entries and the three
geometric progressions in the theorem below.

Legendre's three-square theorem is supplied by the ATLAS formalization.
The bounded-coordinate estimate, arithmetic elimination, checked
witnesses, and record comparison are developed in the companion modules.
-/

@[expose] public section
namespace Conjectures.A396760
open FourSquareBalance

theorem micic (n : ℕ) :
    (0<n ∧ ∀ j,0<j → j<n → sourceGap j<sourceGap n) ↔
    (n=1 ∨ n=11 ∨ n=53 ∨ (∃ k : ℕ,n=96*4^k) ∨
      (∃ k : ℕ,n=224*4^k) ∨ ∃ k : ℕ,n=2816*4^k) := by
  simpa only [original_gap,record,listed] using
    characterize Nat.exists_three_squares_of_not_four_pow_mul_eight_mul_add_seven n

end Conjectures.A396760
