import SymmetricCount
import Pairs
namespace FiroozCount
open Finset

private theorem outer_image (x p : ℕ) :
    outer x p=(range (x.sqrt.primeCounting-p.primeCounting)).image
      (fun i=>Nat.nth Nat.Prime (p.primeCounting+i)) := by
  ext q
  rw [mem_outer,mem_image]
  constructor
  · rintro ⟨pq,above,fit⟩
    let j:=Nat.count Nat.Prime q
    have find : Nat.nth Nat.Prime j=q := Nat.nth_count pq
    have low : p.primeCounting≤j := Nat.count_monotone _ (show p+1≤q by omega)
    have high : j<x.sqrt.primeCounting := (nth_le_primeCount _ _).mpr (find ▸ Nat.le_sqrt.mpr fit)
    refine ⟨j-p.primeCounting,mem_range.mpr (by omega),?_⟩
    rwa [show p.primeCounting+(j-p.primeCounting)=j by omega]
  · rintro ⟨i,hi,rfl⟩
    have small:=mem_range.mp hi
    have bound : p.primeCounting+i<x.sqrt.primeCounting := by omega
    refine ⟨Nat.prime_nth_prime _,?_,Nat.le_sqrt.mp ((nth_le_primeCount _ _).mp bound)⟩
    by_contra! h
    have bad:=(nth_le_primeCount _ _).mpr h
    omega

/-- In a cubic sieve all surviving composites are products of two larger primes.
Indexing those products only needs the prime ranks and inverse ranks in the stated ranges. -/
theorem cubic_survivors {pc atPrime : ℕ→ℕ} {n p s cap indexes : ℕ}
    (rank : ∀ t≤cap,pc t=t.primeCounting)
    (index : ∀ t≤ indexes,t.Prime → atPrime (t.primeCounting-1)=t)
    (pos : 0<n) (small : p≤n) (fit : n≤cap) (root : s=n.sqrt) (lookup : s≤ indexes)
    (cubic : n<(p+1)^3) :
    phi n p.factorial=1+pc n+linearSum (fun i=>pc (n/atPrime i)-i)
      (pc p) (pc s-pc p)-pc p := by
  have within : s≤cap := by rw [root];exact (Nat.sqrt_le_self _).trans fit
  rw [rank _ fit,rank _ (small.trans fit),rank _ within,root]
  have result:=meissel (x:=n) (y:=p) pos small cubic
  rw [outer_image] at result
  rw [sum_image] at result
  · rw [linear_fin]
    have same : (∑ i∈range (n.sqrt.primeCounting-p.primeCounting),
        ((n/Nat.nth Nat.Prime (p.primeCounting+i)).primeCounting-
        (Nat.nth Nat.Prime (p.primeCounting+i)-1).primeCounting)) =
        ∑ i∈range (n.sqrt.primeCounting-p.primeCounting),
        (pc (n/atPrime (p.primeCounting+i))-(p.primeCounting+i)) := by
      apply sum_congr rfl
      intro i hi
      have h:=mem_range.mp hi
      have under : p.primeCounting+i<n.sqrt.primeCounting := by omega
      have upper : n.sqrt.primeCounting≤ indexes.primeCounting :=
        Nat.count_monotone _ (Nat.succ_le_succ (root ▸ lookup))
      rw [checked_nth index (under.trans_le upper),rank _ ((Nat.div_le_self _ _).trans fit)]
      rw [Nat.primeCounting_sub_one,Nat.primeCounting'_nth_eq]
    rw [same] at result;omega
  · intro a ha b hb eq
    have h:=(Nat.nth_strictMono Nat.infinite_setOfPred_prime).injective eq
    omega

def cubicField (pc atPrime : ℕ→ℕ) (n p : ℕ) :=
  1+pc n+linearSum (fun i=>pc (n/atPrime i)-i) (pc p) (pc n.sqrt-pc p)-pc p
/-- Use the two-prime formula only where both tables cover every query and
the number of prime-index terms is within the requested evaluation budget. -/
def cubicCache (pc atPrime : ℕ→ℕ) (cap indexes budget p n : ℕ) : Option ℕ :=
  if 0<n ∧ p≤n ∧ n≤cap ∧ n.sqrt≤ indexes ∧ n<(p+1)^3 ∧ pc n.sqrt-pc p≤budget then
    some (cubicField pc atPrime n p)
  else none

theorem cubic_cache_ok {pc atPrime : ℕ→ℕ} {cap indexes : ℕ}
    (rank : ∀ t≤cap,pc t=t.primeCounting)
    (index : ∀ t≤ indexes,t.Prime → atPrime (t.primeCounting-1)=t)
    (budget p n v : ℕ) (hit : cubicCache pc atPrime cap indexes budget p n=some v) :
    v=phi n p.factorial := by
  unfold cubicCache at hit
  split at hit
  · rename_i h
    obtain ⟨pos,small,fit,lookup,cubic,_⟩:=h
    cases hit
    exact (cubic_survivors rank index pos small fit rfl lookup cubic).symm
  · contradiction

end FiroozCount
#print axioms FiroozCount.cubic_survivors
#print axioms FiroozCount.cubic_cache_ok
