module

public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Data.Finset.Lattice.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Data.Fintype.Sum
public import Mathlib.Data.Fintype.Sigma

/-! # Order-consecutive partitions as actual lists of blocks

We list the last block first. The full list and every nonempty tail must
have an interval as their union. Deleting the last block therefore leaves
an arbitrary smaller interval and an order-consecutive partition of it.
-/

@[expose] public section
namespace Conjectures.OrderedPartition
open Finset
noncomputable section

def interval (a n : ℕ) := Finset.Icc a (a+n)

def covered : List (Finset ℕ) → Finset ℕ
  | [] => ∅
  | b::w => b∪covered w

def proper : List (Finset ℕ) → Prop
  | [] => True
  | b::w => b.Nonempty ∧ Disjoint b (covered w) ∧
      (∃ a n : ℕ, covered (b::w)=interval a n) ∧ proper w

def Consecutive (a n : ℕ) := {w : List (Finset ℕ) // proper w ∧ covered w=interval a n}

theorem left_mem (a n : ℕ) : a∈interval a n := by simp [interval]
theorem right_mem (a n : ℕ) : a+n∈interval a n := by simp [interval]

theorem interval_unique {a b n m : ℕ} (h : interval a n=interval b m) : a=b ∧ n=m := by
  have h₁ := left_mem a n
  have h₂ := left_mem b m
  have h₃ := right_mem a n
  have h₄ := right_mem b m
  rw [h] at h₁ h₃
  rw [← h] at h₂ h₄
  simp only [interval,mem_Icc] at *
  omega

theorem nonempty_blocks {a n : ℕ} (w : Consecutive a n) : w.1≠[] := by
  intro h
  have hc := w.2.2
  rw [h] at hc
  have hm := left_mem a n
  rw [← hc] at hm
  exact (Finset.notMem_empty _ hm)

def solitary (a n : ℕ) : Consecutive a n :=
  ⟨[interval a n],by
    have h : (interval a n).Nonempty := ⟨a,left_mem _ _⟩
    simp [proper,covered,h]
    ⟩

abbrev Smaller (a n : ℕ) :=
  (m : Fin n) × (o : Fin (n-m.val+1)) × Consecutive (a+o.val) m.val

def grow {a n : ℕ} (d : Smaller a n) : Consecutive a n := by
  obtain ⟨m,o,w⟩ := d
  let b := interval a n \ interval (a+o.val) m.val
  have hs : interval (a+o.val) m.val ⊆ interval a n := by
    intro x hx
    simp only [interval,mem_Icc] at *
    omega
  have hb : b.Nonempty := by
    by_cases h : o.val=0
    · refine ⟨a+n,Finset.mem_sdiff.mpr ⟨right_mem _ _,?_⟩⟩
      simp only [interval,mem_Icc]
      omega
    · refine ⟨a,Finset.mem_sdiff.mpr ⟨left_mem _ _,?_⟩⟩
      simp only [interval,mem_Icc]
      omega
  have hc : covered (b::w.1)=interval a n := by
    rw [covered,w.2.2]
    exact Finset.sdiff_union_of_subset hs
  exact ⟨b::w.1,⟨hb,by rw [w.2.2]; exact disjoint_sdiff_self_left,
    ⟨a,n,hc⟩,w.2.1⟩,hc⟩

def wrap (a n : ℕ) : Unit ⊕ Smaller a n → Consecutive a n :=
  Sum.elim (fun _ => solitary a n) grow

theorem wrap_injective (a n : ℕ) : Function.Injective (wrap a n) := by
  intro p q h
  cases p with
  | inl p =>
    cases q with
    | inl q => rfl
    | inr q =>
      obtain ⟨m,o,w⟩ := q
      have ht := congrArg (fun v : Consecutive a n => v.1.tail) h
      exact False.elim (nonempty_blocks w ht.symm)
  | inr p =>
    obtain ⟨m,o,w⟩ := p
    cases q with
    | inl q =>
      have ht := congrArg (fun v : Consecutive a n => v.1.tail) h
      exact False.elim (nonempty_blocks w ht)
    | inr q =>
      obtain ⟨m',o',w'⟩ := q
      have ht : w.1=w'.1 := congrArg (fun v : Consecutive a n => v.1.tail) h
      have hi := interval_unique (w.2.2.symm.trans ((congrArg covered ht).trans w'.2.2))
      have hm : m=m' := Fin.ext hi.2
      subst m'
      have ho : o=o' := Fin.ext (by omega)
      subst o'
      obtain rfl := Subtype.ext ht
      rfl

theorem wrap_surjective (a n : ℕ) : Function.Surjective (wrap a n) := by
  rintro ⟨w,hp,hc⟩
  cases w with
  | nil =>
    have hm := left_mem a n
    rw [← hc] at hm
    exact False.elim (Finset.notMem_empty _ hm)
  | cons b bs =>
    obtain ⟨hb,hdis,_,hrest⟩ := hp
    cases bs with
    | nil =>
      refine ⟨.inl (),Subtype.ext ?_⟩
      change [interval a n]=[b]
      simp only [List.cons.injEq,and_true]
      simpa [covered] using hc.symm
    | cons b' tail =>
      obtain ⟨s,m,hs⟩ := hrest.2.2.1
      have hsub : interval s m⊆interval a n := by
        rw [← hs,← hc]
        exact Finset.subset_union_right
      have h₁ := hsub (left_mem s m)
      have h₂ := hsub (right_mem s m)
      simp only [interval,mem_Icc] at h₁ h₂
      have hlt : m<n := by
        by_contra! hn
        have hsa : s=a := by omega
        have hmn : m=n := by omega
        obtain ⟨x,hx⟩ := hb
        have hx' : x∈interval a n := by rw [← hc]; exact Finset.mem_union_left _ hx
        rw [← hsa,← hmn,← hs] at hx'
        exact Finset.disjoint_left.mp hdis hx hx'
      let i : Fin n := ⟨m,hlt⟩
      let o : Fin (n-i.val+1) := ⟨s-a,by dsimp [i]; omega⟩
      have hoff : a+o.val=s := by dsimp [o]; omega
      let w' : Consecutive (a+o.val) i.val := ⟨b'::tail,hrest,by simpa [hoff,i] using hs⟩
      refine ⟨.inr ⟨i,o,w'⟩,Subtype.ext ?_⟩
      change (interval a n \ interval (a+o.val) i.val)::b'::tail=b::b'::tail
      congr 1
      rw [hoff,← hc,← hs]
      change (b∪covered (b'::tail)) \ covered (b'::tail)=b
      ext x
      simp only [mem_sdiff,mem_union]
      have hd : x∈b → x∉covered (b'::tail) := fun h₁ h₂ => Finset.disjoint_left.mp hdis h₁ h₂
      tauto

def wrapEquiv (a n : ℕ) : Unit ⊕ Smaller a n ≃ Consecutive a n :=
  Equiv.ofBijective _ ⟨wrap_injective a n,wrap_surjective a n⟩

instance consecutiveFinite (a n : ℕ) : Finite (Consecutive a n) := by
  induction n using Nat.strong_induction_on generalizing a with
  | h n ih =>
    let (m : Fin n) (o : Fin (n-m.val+1)) : Fintype (Consecutive (a+o.val) m.val) :=
      @Fintype.ofFinite _ (ih m.val m.isLt _)
    exact Finite.of_equiv _ (wrapEquiv a n)

end
end Conjectures.OrderedPartition
