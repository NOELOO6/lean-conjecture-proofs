module
public import Bounds
@[expose] public section
namespace Aliquot
open OMA.S_oeis_a177900

theorem zero_iff (n : ℕ) :
    a n=0 ↔ ¬∃ k, 0<k ∧ properDivSum k=Nat.nth Nat.Prime n := by
  classical
  let s := {k : ℕ | 0<k ∧ properDivSum k=Nat.nth Nat.Prime n}
  change sInf s=0 ↔ ¬s.Nonempty
  constructor
  · intro hz hs
    have hh := Nat.sInf_mem hs
    rw [hz] at hh
    exact Nat.lt_irrefl 0 hh.1
  · intro hn
    rw [Set.not_nonempty_iff_eq_empty.mp hn]
    simp

theorem classify (n : ℕ) : let p := Nat.nth Nat.Prime n
    a n=0 ↔ p=2 ∨ p=5 ∨
    (11≤p ∧ ¬(∃ q r : ℕ, q.Prime ∧ r.Prime ∧ q≠r ∧ 1+q+r=p) ∧
      ∀ k : ℕ, 0<k → k≤(p-1)^2 → properDivSum k≠p) := by
  let p := Nat.nth Nat.Prime n
  have prime : p.Prime := Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime n
  change a n=0 ↔ p=2 ∨ p=5 ∨ _
  rw [zero_iff]
  constructor
  · intro hn
    by_cases h2 : p=2
    · exact Or.inl h2
    by_cases h5 : p=5
    · exact Or.inr (Or.inl h5)
    have h3 : p≠3 := fun e => hn ⟨4,by decide,small_witnesses.1.trans e.symm⟩
    have h7 : p≠7 := fun e => hn ⟨8,by decide,small_witnesses.2.trans e.symm⟩
    have big : 11≤p := by
      by_contra! ht
      interval_cases p <;> norm_num at *
    refine Or.inr (Or.inr ⟨big,?_,?_⟩)
    · rintro ⟨q,r,hq,hr,hd,h⟩
      exact hn ⟨q*r,Nat.mul_pos hq.pos hr.pos,(distinct_product hq hr hd).trans h⟩
    · exact fun k hk _ he => hn ⟨k,hk,he⟩
  · rintro (h|h|⟨hl,_,h⟩) ⟨k,hk,he⟩
    · exact (avoid_two_five k).1 (he.trans h)
    · exact (avoid_two_five k).2 (he.trans h)
    · have eq : properDivSum k=p := he
      have size := inverse_bound (k:=k) (by omega)
      rw [eq] at size
      exact h k hk size eq

#print axioms classify
end Aliquot
