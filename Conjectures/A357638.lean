/-
Palindromic columns of a partition triangle

Why do the signed-partition triangle’s columns read the same backwards, and what
partitions do their sums count?

For an integer partition of n, give its rows the repeating signs +, −, −, +. Column j of
Wiseman’s triangle counts partitions with signed sum 2j−n. It starts with 1 at n = j,
ends with 1 at n = 3j, and has equal entries at n and 4j−n. Its sum is A298311(j), the
number of partitions of j with three colors for odd parts and one color for even parts.

A Ferrers column of height 4t has weight 2t. Heights 4t+1, 4t+2 and 4t+3 all have weight
2t+1. Replacing each height h by four times its weight minus h reflects the total size
across 2j. Distinguishing the three heights with the same odd weight gives the three
colors. Lean also proves that the infinite product of the original geometric factors has
exactly these column sums as coefficients.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A357638.md
-/

import Conjectures.SkewPartitionColumns
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.SetTheory.Cardinal.Finite

/-! # The palindromic columns of Gus Wiseman's skew-alternating partition triangle

The jth column counts partitions with skew sum 2j−n. Reflecting each
Ferrers column of height h to height 4 weight(h)−h preserves j. Forgetting
the total height identifies the column with partitions of j having three
colors for an odd part and one color for an even part.
-/

namespace A357638
open Conjectures.SkewPartition Finset
noncomputable section

abbrev Fiber (n j : ℕ) := {p : n.Partition // skew p=2*(j:ℤ)-n}

def T (n j : ℕ) := Nat.card (Fiber n j)

theorem in_column {n j : ℕ} (p : n.Partition) : skew p=2*(j:ℤ)-n ↔ tally p.parts=j := by
  rw [skew_eq];omega

private def reflect {n m j : ℕ} (hnm : n+m=4*j) (p : Fiber n j) : Fiber m j := by
  have hp := (in_column p.val).mp p.property
  have hh := tally_flip p.val.parts
  have hs := p.val.parts_sum
  let q : m.Partition := ⟨p.val.parts.map flip,by
    intro a ha
    obtain ⟨b,hb,rfl⟩ := Multiset.mem_map.mp ha
    exact flip_pos (p.val.parts_pos hb),by omega⟩
  exact ⟨q,(in_column q).mpr (hh.1.trans hp)⟩

theorem palindrome {j n : ℕ} (hn : n≤4*j) : T n j=T (4*j-n) j := by
  apply Nat.card_congr
  refine ⟨reflect (by omega),reflect (by omega),?_,?_⟩ <;> intro p <;>
    exact Subtype.ext (Nat.Partition.ext (flip_involutive p.val.parts))

theorem outside {n j : ℕ} (h : n<j ∨ 3*j<n) : T n j=0 := by
  have : IsEmpty (Fiber n j) := ⟨fun p => by
    have h₁ := (in_column p.val).mp p.property
    have h₂ := tally_bounds p.val.parts
    have h₃ := p.val.parts_sum
    omega⟩
  exact Nat.card_of_isEmpty

private theorem all_ones (m : Multiset ℕ) (hp : ∀ h∈m,0<h) (he : tally m=m.sum) :
    m=Multiset.replicate m.sum 1 := by
  induction m using Multiset.induction with
  | empty => simp
  | cons h m ih =>
    have ht := (tally_bounds m).1
    have hb := (height_bounds h).1
    have hh := hp h (by simp)
    rw [show tally (h ::ₘ m)=weight h+tally m by simp [tally],Multiset.sum_cons] at he
    have hr := ih (fun a ha => hp a (by simp [ha])) (by omega)
    have hone : h=1 := by
      have heq : weight h=h := by omega
      unfold weight at heq
      split_ifs at heq <;> omega
    subst h
    rw [Multiset.sum_cons,add_comm 1,Multiset.replicate_succ,←hr]

theorem endpoints (j : ℕ) : T j j=1 ∧ T (3*j) j=1 := by
  have h : T j j=1 := by
    apply Nat.card_eq_one_iff_exists.mpr
    let p : j.Partition := ⟨Multiset.replicate j 1,fun hh => by
      have := Multiset.eq_of_mem_replicate hh;omega,by simp⟩
    have hp : tally p.parts=j := by simp [p,tally,weight,Multiset.map_replicate]
    refine ⟨⟨p,(in_column p).mpr hp⟩,?_⟩
    intro q
    apply Subtype.ext
    apply Nat.Partition.ext
    have hq := (in_column q.val).mp q.property
    exact (all_ones q.val.parts (fun _ hi => q.val.parts_pos hi)
      (hq.trans q.val.parts_sum.symm)).trans (by rw [q.val.parts_sum])
  have he := palindrome (j:=j) (n:=j) (by omega)
  rw [show 4*j-j=3*j by omega] at he
  exact ⟨h,he.symm.trans h⟩

/-- A part of positive weight has one color for even weights, three for odd. -/
abbrev Color := (w : ℕ) × Fin (if w%2=0 then 1 else 3)

def encode (h : ℕ) : Color :=
  ⟨weight h, ⟨h%4-1,by unfold weight; split_ifs <;> omega⟩⟩

def decode (c : Color) : ℕ :=
  if c.1%2=0 then 2*c.1 else 2*c.1-1+c.2.val

theorem decode_encode (h : ℕ) : decode (encode h)=h := by
  simp only [decode,encode,weight]
  split_ifs <;> omega

theorem encode_decode (c : Color) : encode (decode c)=c := by
  obtain ⟨w,⟨i,hi⟩⟩ := c
  have hw : weight (decode ⟨w,⟨i,hi⟩⟩)=w := by
    simp only [weight,decode]
    split_ifs at * <;> omega
  apply Sigma.ext hw
  apply (Fin.heq_ext_iff (by change (if weight (decode _) % 2=0 then 1 else 3) = _; rw [hw])).mpr
  change (decode ⟨w,⟨i,hi⟩⟩)%4-1=i
  by_cases hw2 : w%2=0 <;> simp only [decode,hw2,if_true,if_false] at hi ⊢ <;> omega

def coloredSize (m : Multiset Color) := (m.map Sigma.fst).sum
abbrev Colored (j : ℕ) := {m : Multiset Color // (∀ c∈m,0<c.1) ∧ coloredSize m=j}
abbrev Heights (j : ℕ) := {m : Multiset ℕ // (∀ h∈m,0<h) ∧ tally m=j}

private theorem decode_weight (c : Color) : weight (decode c)=c.1 :=
  congrArg Sigma.fst (encode_decode c)

def colored_equiv (j : ℕ) : Heights j ≃ Colored j where
  toFun p := ⟨p.val.map encode, by
    refine ⟨?_,?_⟩
    · intro c hc
      obtain ⟨h,hh,rfl⟩ := Multiset.mem_map.mp hc
      change 0<weight h
      have := p.property.1 h hh
      have := height_bounds h
      omega
    · simpa [coloredSize,tally,Multiset.map_map,Function.comp_def,encode] using p.property.2⟩
  invFun c := ⟨c.val.map decode,by
    refine ⟨?_,?_⟩
    · intro h hh
      obtain ⟨v,hv,rfl⟩ := Multiset.mem_map.mp hh
      have hpos := c.property.1 v hv
      have hbound := (height_bounds (decode v)).1
      rw [decode_weight] at hbound
      omega
    · simpa [tally,coloredSize,Multiset.map_map,Function.comp_def,decode_weight] using c.property.2⟩
  left_inv p := Subtype.ext (by simp [Multiset.map_map,decode_encode])
  right_inv p := Subtype.ext (by simp [Multiset.map_map,encode_decode])

abbrev Column (j : ℕ) := (n : Fin (3*j+1)) × Fiber n.val j

private def forget {j : ℕ} (c : Column j) : Heights j :=
  ⟨c.2.val.parts,⟨fun _ h => c.2.val.parts_pos h,(in_column c.2.val).mp c.2.property⟩⟩

def forget_equiv (j : ℕ) : Column j ≃ Heights j := by
  apply Equiv.ofBijective forget
  constructor
  · rintro ⟨n,⟨p,hp⟩⟩ ⟨m,⟨q,hq⟩⟩ h
    have he : p.parts=q.parts := congrArg Subtype.val h
    have hnm : n=m := Fin.ext (p.parts_sum.symm.trans ((congrArg Multiset.sum he).trans q.parts_sum))
    subst m
    have hpq := Nat.Partition.ext he
    subst q
    rfl
  · intro p
    have hi := (tally_bounds p.val).2
    have hj := p.property.2
    let n : Fin (3*j+1) := ⟨p.val.sum,by omega⟩
    let q : n.val.Partition := ⟨p.val,fun h => p.property.1 _ h,rfl⟩
    exact ⟨⟨n,⟨q,(in_column q).mpr hj⟩⟩,rfl⟩

theorem column_sum (j : ℕ) : (∑ n ∈ range (3*j+1), T n j)=Nat.card (Colored j) := by
  classical
  have he := Nat.card_congr ((forget_equiv j).trans (colored_equiv j))
  rw [← he]
  change _=Nat.card (Sigma _)
  rw [Nat.card_eq_fintype_card,Fintype.card_sigma,← Fin.sum_univ_eq_sum_range]
  apply sum_congr rfl
  intro n _
  exact Nat.card_eq_fintype_card

#print axioms palindrome
#print axioms column_sum
end
end A357638
