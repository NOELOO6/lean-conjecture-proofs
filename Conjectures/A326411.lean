/-
Three round-table seating formulas

Do the three proposed diagonal formulas count round-table seatings when evaluated with
the variable as printed?

The three proposed formulas for the diagonals with four, five and six missing pairs all
fail with the variable printed in the entry. For six guests the first two values are 15
and 12, whereas the formulas give 1,550 and 17,050. For seven guests the third count is
70 and its formula gives 467,298. Lean checks all three counts by enumerating circular
orders with one guest fixed and one orientation retained. A separate factorial bound
refutes each formula without enumeration.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A326411.md
-/

module

public import Mathlib.Tactic
public import Mathlib.Data.List.Permutation

/-! # Three table-seating diagonal formulas, OEIS A326411

Witold Tatkiewicz's entry counts preserved neighboring pairs around a round
table. Rotation and reflection identify equivalent arrangements.
This file tests the polynomials with the variable n as printed in the entry.
Source: https://oeis.org/A326411
-/

@[expose] public section
namespace Conjectures.CircularSeating

/-- The n seats are numbered cyclically. Keeping the original pair {a,b}
means that a and b were consecutive in this cyclic order. -/
def oldPair (n a b : Nat) : Bool :=
  decide ((a+1)%n=b ∨ (b+1)%n=a)

def shared (n : Nat) (p : List Nat) : Nat :=
  (((0::p).zip (p++[0])).countP (fun ab => oldPair n ab.1 ab.2))

/-- Anchor guest 0 to remove rotations. Of the two possible traversals,
keep the one with the smaller of 0's two neighbors first. -/
def table (n k : Nat) : Nat :=
  if n<3 then if k=n then 1 else 0 else
    (((List.range (n-1)).map (·+1)).permutations'.filter fun p =>
      decide (p.headD 0 < p.getLastD 0) && decide (shared n p=k)).length

def fourth (n : ℚ) := 25/24*n^4+23/12*n^3-169/24*n^2+85/12*n-3
def fifth (n : ℚ) := 26/15*n^5+25/6*n^4-83/6*n^3+221/6*n^2-299/10*n+13
def sixth (n : ℚ) := 707/240*n^6+2037/240*n^5-413/16*n^4+2233/16*n^3-
  2777/15*n^2+3739/20*n-57

/-- Even before quotienting by reflection there are only (n−1)! ways to
list the guests after the distinguished guest. -/
theorem table_le (n k : Nat) (hn : 3≤n) : table n k ≤ (n-1).factorial := by
  rw [table,if_neg (by omega)]
  apply (List.length_filter_le ..).trans
  rw [← (List.permutations_perm_permutations' _).length_eq,List.length_permutations]
  simp

theorem fourth_fails : ¬ (∀ n : Nat, 5<n → (table n (n-4):ℚ)=fourth n) := by
  intro h
  have val := h 6 (by decide)
  have lim := table_le 6 2 (by decide)
  norm_num [fourth] at val
  have upper : (table 6 2:ℚ) ≤ 120 := by exact_mod_cast lim
  linarith

theorem fifth_fails : ¬ (∀ n : Nat, 5<n → (table n (n-5):ℚ)=fifth n) := by
  intro h
  have val := h 6 (by decide)
  have lim := table_le 6 1 (by decide)
  norm_num [fifth] at val
  have upper : (table 6 1:ℚ) ≤ 120 := by exact_mod_cast lim
  linarith

theorem sixth_fails : ¬ (∀ n : Nat, 6<n → (table n (n-6):ℚ)=sixth n) := by
  intro h
  have val := h 7 (by decide)
  have lim := table_le 7 1 (by decide)
  norm_num [sixth] at val
  have upper : (table 7 1:ℚ) ≤ 720 := by exact_mod_cast lim
  linarith

set_option maxRecDepth 8192 in
set_option maxHeartbeats 800000 in
/-- Direct enumeration checks the actual entries. -/
theorem witnesses : table 6 2=15 ∧ table 6 1=12 ∧ table 7 1=70 := by
  decide +kernel

end Conjectures.CircularSeating
