/-
Superprimorial divisors and the Bell triangle

Can the entries of the Bell triangle be recovered by counting divisors with specified
prime exponents?

Gus Wiseman conjectured that entry (n,k) counts divisors of the nth superprimorial whose
positive prime exponents are all distinct and whose power of two is exactly 2ᵏ. The proof
gives a bijection with integer vectors on a staircase and derives the Bell–Aitken
recurrence, including the initial column of Bell numbers and the empty case.

When the last entry is k+1, none of the preceding entries can equal k+1. Removing that
row, closing the gap among the allowed values, and moving one row of capacity k to the
end gives a smaller staircase whose last entry is at most k. This identifies the entry
with a partial sum in the previous row. Those partial sums form the classical Aitken
triangle.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A095149.md
-/

module

public import Conjectures.AitkenRows
public import Conjectures.SuperprimorialDivisors
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Data.Fin.Rev

/-! # The distinct-multiplicity divisors in the Bell–Aitken triangle

This proves Gus Wiseman's conjecture for OEIS A095149, including zero
indices. The divisors are natural numbers with odd part m and exact
power of two 2ᵏ. The triangle uses Mathlib's Bell numbers.
-/

@[expose] public section
namespace Conjectures.Superprimorial
open Finset
noncomputable section

/-- The defining prime product of OEIS A006939 in increasing prime order. -/
def chernoff (n : ℕ) := ∏ i : Fin n, Nat.nth Nat.Prime i.val ^ (n-i.val)

theorem prime_product (n : ℕ) : superprimorial n=chernoff n := by
  let f (i : Fin (n+1)) := Nat.nth Nat.Prime i.val ^ (n-i.val)
  have h : ∀ i : Fin (n+1), f (Fin.revPerm i)=label i ^ i.val := by
    intro i
    have hi : i.val≤n := by omega
    change Nat.nth Nat.Prime i.rev.val ^ (n-i.rev.val)=_
    simp [Fin.val_rev,Nat.sub_sub_self hi,label]
  calc
    superprimorial n = ∏ i, f (Fin.revPerm i) := by
      unfold superprimorial encode
      exact Finset.prod_congr rfl fun i _ => (h i).symm
    _ = ∏ i, f i := Equiv.prod_comp _ _
    _ = chernoff n := by simp [Fin.prod_univ_castSucc,f,chernoff]

theorem count_divisors (n k : ℕ) (hk : k≤n) :
    Nat.card {d : ℕ // d∣chernoff n ∧ distinctMultiplicities d ∧
      ∃ m : ℕ, Odd m ∧ d=m*2^k}=triangle n k := by
  rw [← prime_product]
  exact (Nat.card_congr (divisorEquiv n k)).symm.trans (row_triangle n k hk)

#print axioms count_divisors
end
end Conjectures.Superprimorial
