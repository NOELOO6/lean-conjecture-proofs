/-
Two kinds of ordered set partitions

Do the interval-prefix condition and the ordering condition on nonadjacent blocks select
equally many ordered set partitions?

Wiseman asked whether two families of ordered set partitions of n+1 elements have the
same size. In the original family, the union of every initial group of blocks is an
interval. In the proposed family, elements in nonadjacent blocks occur in increasing
order across the blocks. The two counts are equal for every n and begin 1, 3, 10, 34,
116.

For the proposed family, record the block label of each element. While reading the labels
from the smallest element onward, the only smaller label that can still be missing lies
immediately below the current maximum. Three prefix states suffice to count the completed
words. For the original family, deleting the final block leaves a shorter interval whose
starting point can be chosen explicitly. Both counts satisfy a(n+2) = 4a(n+1) − 2a(n).

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A007052.md
-/

module

public import Conjectures.PartitionWordEnumeration
public import Mathlib.Data.List.OfFn
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise

/-! # Wiseman's ordered set partition conjecture (OEIS A007052)

Assign to each element its block number. Requiring the image to be an
initial interval forces all the ordered blocks to be nonempty. If an
element lies two or more blocks before another, it must be the smaller
element. The resulting count obeys the defining A007052 recurrence.
-/

@[expose] public section
namespace Conjectures.OrderedPartition
open Finset Status
noncomputable section

def packed {N : ℕ} (f : Fin N → ℕ) := ∃ b : ℕ, ∀ j : ℕ, (∃ i, f i=j) ↔ j<b

def restriction {N : ℕ} (f : Fin N → ℕ) := ∀ i j : Fin N, f i+1<f j → i<j

def Partitions (n : ℕ) := {f : Fin (n+1) → ℕ // packed f ∧ restriction f}

def wordOf {N : ℕ} (f : Fin N → ℕ) := List.ofFn fun i => f i.rev

theorem word_ne {n : ℕ} (f : Fin (n+1) → ℕ) : wordOf f≠[] := by simp [wordOf]

theorem word_mem {N : ℕ} (f : Fin N → ℕ) (j : ℕ) :
    j∈wordOf f ↔ ∃ i, f i=j := by
  rw [wordOf,List.mem_ofFn]
  exact ⟨fun ⟨i,h⟩ => ⟨i.rev,h⟩,fun ⟨i,h⟩ => ⟨i.rev,by simpa using h⟩⟩

theorem packed_iff {n : ℕ} (f : Fin (n+1) → ℕ) : packed f ↔ full (wordOf f) := by
  constructor
  · rintro ⟨b,h⟩ j hj
    have he := (h _).mp ((word_mem _ _).mp (high_mem (word_ne f)))
    exact (word_mem _ _).mpr ((h _).mpr (by omega))
  · intro h
    refine ⟨high (wordOf f)+1,fun j => ?_⟩
    rw [← word_mem]
    exact ⟨fun hj => Nat.lt_succ_of_le (le_high hj),fun hj => h _ (Nat.le_of_lt_succ hj)⟩

theorem restriction_iff {N : ℕ} (f : Fin N → ℕ) : restriction f ↔ ordered (wordOf f) := by
  rw [ordered,wordOf,List.pairwise_ofFn]
  constructor
  · intro h i j hij
    by_contra! e
    have := h i.rev j.rev e
    have h' : j.rev < i.rev := Fin.rev_lt_rev.mpr hij
    exact (not_lt_of_ge h'.le) this
  · intro h i j he
    by_contra! hn
    have hne : j≠i := by rintro rfl; omega
    have h' := h (i := i.rev) (j := j.rev) (Fin.rev_lt_rev.mpr (lt_of_le_of_ne hn hne))
    simp at h'
    omega

def accepted (n : ℕ) := (layer n).filter fun w => status w≠gap

theorem word_accepted (n : ℕ) (f : Fin (n+1) → ℕ) :
    wordOf f∈accepted n ↔ packed f ∧ restriction f := by
  rw [accepted,Finset.mem_filter,layer_iff,packed_iff,restriction_iff]
  have hl : (wordOf f).length=n+1 := by simp [wordOf]
  constructor
  · rintro ⟨⟨_,ha⟩,hs⟩
    exact ⟨(status_eq_full (word_ne _) ha).mpr hs,ha.1⟩
  · rintro ⟨hf,ho⟩
    have ha : admissible (wordOf f) := ⟨ho,fun j hj => hf j (by omega)⟩
    exact ⟨⟨hl,ha⟩,(status_eq_full (word_ne _) ha).mp hf⟩

theorem all_words {N : ℕ} (w : List ℕ) (hw : w.length=N) :
    ∃ f : Fin N → ℕ, wordOf f=w := by
  subst N
  exact ⟨fun i => w.get i.rev,by simp [wordOf]⟩

def partitionEquiv (n : ℕ) : Partitions n ≃ ↥(accepted n) := by
  let φ (f : Partitions n) : ↥(accepted n) := ⟨wordOf f.1,(word_accepted _ _).mpr f.2⟩
  apply Equiv.ofBijective φ
  constructor
  · intro f g h
    apply Subtype.ext
    have he := List.ofFn_injective (congrArg Subtype.val h : wordOf f.1=wordOf g.1)
    funext i
    simpa using congrFun he i.rev
  · intro w
    have hl := ((layer_iff _ _).mp (Finset.mem_filter.mp w.2).1).1
    obtain ⟨f,hf⟩ := all_words _ hl
    have h := (word_accepted n f).mp (hf ▸ w.2)
    exact ⟨⟨f,h⟩,Subtype.ext hf⟩

theorem count_partitions (n : ℕ) : Nat.card (Partitions n)=sequence n := by
  rw [Nat.card_congr (partitionEquiv n),Nat.card_eq_fintype_card,Fintype.card_coe,
    ← complete_count,weighted,accepted,Finset.card_filter]
  apply Finset.sum_congr rfl
  intro w _
  cases status w <;> simp [weight]

#print axioms count_partitions
end
end Conjectures.OrderedPartition
