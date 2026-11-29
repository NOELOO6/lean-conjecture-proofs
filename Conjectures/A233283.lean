/-
Record positions of consecutive Fibonacci divisors

Which records occur in the successive least common multiples of Fibonacci ranks of
apparition?

For each positive m, take the least positive Fibonacci index whose term is divisible by
m. Antti Karttunen conjectured that the record values of the successive least common
multiples of these entry ranks are exactly the record positions of A233284, the longest
initial interval of positive integers dividing a Fibonacci number.

Let L(m) be the prefix least common multiple and let H(n) be the length of that interval
for F(n). The proof establishes L(m) divides n if and only if m ≤ H(n). Hence L(m) is the
first index at which the interval can reach m. Every record position n satisfies n =
L(H(n)), and every positive value of L is a record position. These records are unbounded.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A233283.md
-/

module

public import Conjectures.FibonacciDivisorPrefix

/-! # Record values of partial least common multiples of Fibonacci entry ranks

For positive n let M(n) be the longest initial interval of integers
that all divide F(n). The partial least common multiple L(m) of the
entry ranks is the first index at which M can reach m. This identifies
the two record sequences in A233283 and A233284, including their
first term and all later records.
-/

@[expose] public section
namespace Conjectures.FibonacciRecords
open Finset
noncomputable section

def recordAt (f : ℕ → ℕ) (n : ℕ) := 0<n ∧ ∀ k,0<k → k<n → f k<f n

theorem range_record {m : ℕ} (hm : 0<m) : ∃ j,recordAt rankLCM j ∧ rankLCM j=rankLCM m := by
  have ex : ∃ j,0<j ∧ rankLCM j=rankLCM m := ⟨m,hm,rfl⟩
  let j:=Nat.find ex
  obtain ⟨pos,eq⟩:=Nat.find_spec ex
  refine ⟨j,⟨pos,?_⟩,eq⟩
  intro k hk lt
  have le:=prefix_mono lt.le
  have different : rankLCM k≠rankLCM j := fun h =>
    Nat.find_min ex lt ⟨hk,h.trans eq⟩
  exact lt_of_le_of_ne le different

theorem prefix_record_capacity {m : ℕ} (hm : 0<m) : recordAt capacity (rankLCM m) := by
  have pos:=prefix_pos m
  have bound:=(prefix_capacity pos m).mp (dvd_refl _)
  refine ⟨pos,?_⟩
  intro k hk lt
  by_contra! bad
  have h:=(prefix_capacity hk m).mpr (bound.trans bad)
  exact (Nat.not_le.mpr lt) (Nat.le_of_dvd hk h)

theorem record_fixed {n : ℕ} (h : recordAt capacity n) : rankLCM (capacity n)=n := by
  have d:=(prefix_capacity h.1 (capacity n)).mpr (le_refl _)
  have le:=Nat.le_of_dvd h.1 d
  apply le_antisymm le
  by_contra! lt
  have pos:=prefix_pos (capacity n)
  have b:=(prefix_capacity pos (capacity n)).mp (dvd_refl _)
  exact (Nat.not_le.mpr (h.2 _ pos lt)) b

theorem same_records (n : ℕ) :
    (∃ j,recordAt rankLCM j ∧ rankLCM j=n) ↔ recordAt capacity n := by
  constructor
  · rintro ⟨j,h,rfl⟩;exact prefix_record_capacity h.1
  · intro h
    obtain ⟨j,hj,e⟩:=range_record (capacity_pos h.1)
    exact ⟨j,hj,e.trans (record_fixed h)⟩

theorem unbounded_records (B : ℕ) : ∃ n,B<n ∧ recordAt capacity n := by
  let m:=1+(range (B+1)).sup capacity
  have hm : 0<m := by dsimp [m];omega
  refine ⟨rankLCM m,?_,prefix_record_capacity hm⟩
  by_contra! bad
  have b:=(prefix_capacity (prefix_pos m) m).mp (dvd_refl _)
  have le:=le_sup (f:=capacity) (mem_range.mpr (by omega : rankLCM m<B+1))
  exact (Nat.not_le.mpr (show (range (B+1)).sup capacity<m by dsimp [m];omega)) (b.trans le)

/-- A formulation using only the two source definitions. It also asserts
that the record positions are unbounded. -/
theorem karttunen : (∀ n,(∃ j,recordAt rankLCM j ∧ rankLCM j=n) ↔ recordAt capacity n) ∧
    ∀ B,∃ n,B<n ∧ recordAt capacity n := ⟨same_records,unbounded_records⟩

end
end Conjectures.FibonacciRecords
