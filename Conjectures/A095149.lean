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
