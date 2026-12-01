import UniversalChain
import ExtraHoles
import BatchHoles
import RegisteredForms
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCert.Long
open Firoozbakht BatchTest
theorem counterexample (gap : (initial From 2).gap=0 ∨ (initial From 2).gap= -1) :
    ∃ k : ℕ, 1≤k ∧ k≠3 ∧ k%3≠1 ∧ ∀ m, ¬(primeConcat k m).Prime :=
  certified_window (span:=1295209) (v:=s367) (by decide)
    (walk367 Full.complete Extra.complete) all_classes gap
open OMA.S_oeis_a083677 in
theorem a083677 (gap : (initial From 2).gap=0 ∨ (initial From 2).gap= -1) :
    ¬ (∀ n : ℕ, 1≤n → n≠3 → ¬(n%3=1 ∧ sumFirstPrimes n%3=0) →
      ∃ k : ℕ, k<n*Nat.nth Nat.Prime (n-1) ∧ Nat.Prime (f n k)) :=
  OMA.S_oeis_a083677.refuted_by (counterexample gap)
open OMA.S_oeis_a083684 in
theorem a083684 (gap : (initial From 2).gap=0 ∨ (initial From 2).gap= -1) :
    ¬(∀ n : ℕ, InSeq n → n=3 ∨ (n%3=1 ∧ 3∣∑ i∈Finset.range n,Nat.nth Nat.Prime i)) :=
  OMA.S_oeis_a083684.refuted_by (counterexample gap)
end FiroozCert.Long
#print axioms FiroozCert.Long.a083677
#print axioms FiroozCert.Long.a083684
