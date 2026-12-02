import SharedBalanceRoots
import EndpointResidue14
import EndpointResidue15

/-!
Farideh Firoozbakht's prime concatenation conjectures, formalized by
@Dugongue and Sudharsan Rajendiran. The prior affine reduction is due to
@jgx0 (LeftToSolve pull request 119725).
-/
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace FiroozCert.LastEndpointRoots
open FiroozCount

theorem balance (last : (Firoozbakht.below 16 : ZMod 11) = 9) : Balanced.balance :=
  by
    left
    apply (ZMod.natCast_eq_natCast_iff' _ 7 11).mp
    simp only [Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, last, Transfer14.residue, OriginalEnd15.residue]
    decide

open OMA.S_oeis_a083677 in
theorem a083677 (last : (Firoozbakht.below 16 : ZMod 11) = 9) :
    ¬ (∀ n : ℕ, 1 ≤ n → n ≠ 3 → ¬ (n % 3 = 1 ∧ sumFirstPrimes n % 3 = 0) →
      ∃ k : ℕ, k < n * Nat.nth Nat.Prime (n - 1) ∧ Nat.Prime (f n k)) :=
  Balanced.a083677 (balance last)

open OMA.S_oeis_a083684 in
theorem a083684 (last : (Firoozbakht.below 16 : ZMod 11) = 9) :
    ¬ (∀ k : ℕ, InSeq k →
      k = 3 ∨ (k % 3 = 1 ∧ 3 ∣ ∑ i ∈ Finset.range k, Nat.nth Nat.Prime i)) :=
  Balanced.a083684 (balance last)
end FiroozCert.LastEndpointRoots
#print axioms FiroozCert.LastEndpointRoots.a083677
#print axioms FiroozCert.LastEndpointRoots.a083684
