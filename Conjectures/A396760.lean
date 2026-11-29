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
