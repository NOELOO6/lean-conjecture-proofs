module

public import Mathlib.Combinatorics.Colex
public import Mathlib.Data.Nat.Pairing
public import Mathlib.RingTheory.PowerSeries.Basic
public import Mathlib.Tactic

/-! # The INRIA finite-set grammar in A052829 and A052870

An object S is a finite set of *distinct* branches. A branch B consists
of a positive unary string and another object S. Encode each pair by
the natural pairing function and each finite child set by its binary
indicator. This gives canonical codes, with no arbitrary child order.
-/

@[expose] public section
namespace Conjectures.SetGrammar
open Finset PowerSeries
open scoped PowerSeries
noncomputable section

abbrev children := Finset.equivBitIndices

theorem smaller {t b : ℕ} (hb : b∈children t) : (Nat.unpair b).2<t := by
  have h : b∈t.bitIndices := by simpa [children] using hb
  exact (Nat.unpair_right_le b).trans_lt ((Nat.lt_two_pow_self).trans_le (Nat.two_pow_le_of_mem_bitIndices h))

def mass (t : ℕ) : ℕ :=
  (children t).attach.sum (fun b => (Nat.unpair b.val).1+1+mass (Nat.unpair b.val).2)
termination_by t
decreasing_by exact smaller b.property

def weight (b : ℕ) := (Nat.unpair b).1+1+mass (Nat.unpair b).2
theorem mass_eq (t : ℕ) : mass t=∑ b∈children t,weight b := by
  rw [mass,← sum_attach (children t) weight]
  rfl

theorem weight_pos (b : ℕ) : 0<weight b := by unfold weight;omega
theorem weight_pair (j s : ℕ) : weight (Nat.pair j s)=j+1+mass s := by simp [weight]

theorem whole_small {t b : ℕ} (hb : b∈children t) : weight b≤mass t := by
  rw [mass_eq]
  exact single_le_sum (f:=weight) (fun _ _ => Nat.zero_le _) hb

def bound : ℕ → Finset ℕ
  | 0 => {0}
  | n+1 => (((range (n+1) ×ˢ bound n).image (fun p => Nat.pair p.1 p.2)).powerset).image children.symm

theorem contains (n t : ℕ) (ht : mass t≤n) : t∈bound n := by
  induction n generalizing t with
  | zero =>
    have eq : children t=∅ := eq_empty_iff_forall_notMem.mpr (fun b hb => by
      have a:=whole_small hb;have h:=weight_pos b;omega)
    have zero : children 0=∅ := by decide
    have := children.injective (eq.trans zero.symm)
    simp [bound,this]
  | succ n ih =>
    apply mem_image.mpr ⟨children t,mem_powerset.mpr _,children.symm_apply_apply t⟩
    intro b hb
    have small:=le_trans (whole_small hb) ht
    unfold weight at small
    apply mem_image.mpr ⟨Nat.unpair b,mem_product.mpr ⟨mem_range.mpr (by omega),ih _ (by omega)⟩,Nat.pair_unpair b⟩

def objects (k : ℕ) := (bound k).filter fun t => mass t=k
@[simp] theorem mem_objects {k t : ℕ} : t∈objects k ↔ mass t=k := by
  simp only [objects,mem_filter,and_iff_right_iff_imp]; exact fun h => contains _ _ h.le

def branchPool (n : ℕ) := ((range n ×ˢ bound n).image (fun p => Nat.pair p.1 p.2)).filter
  fun b => weight b≤n
@[simp] theorem mem_pool {n b : ℕ} : b∈branchPool n ↔ weight b≤n := by
  rw [branchPool,mem_filter,and_iff_right_iff_imp]
  intro h
  unfold weight at h
  exact mem_image.mpr ⟨Nat.unpair b,mem_product.mpr ⟨mem_range.mpr (by omega),contains _ _ (by omega)⟩,Nat.pair_unpair b⟩

def objectCount (n : ℕ) := (objects n).card
def branchCount (n : ℕ) := ((branchPool n).filter (fun b => weight b=n)).card

/-- Branches of total mass n+1 are uniquely determined by a child of mass at most n:
the remaining positive amount specifies the unary string. -/
theorem branch_cumulative (n : ℕ) : branchCount (n+1)=∑ k∈range (n+1),objectCount k := by
  unfold branchCount objectCount
  rw [← card_biUnion (s:=range (n+1)) (t:=objects) (by
    intro i _ j _ ne;apply disjoint_left.mpr;intro t h₁ h₂;exact ne ((mem_objects.mp h₁).symm.trans (mem_objects.mp h₂)))]
  apply card_bij (fun b _ => (Nat.unpair b).2)
  · intro b hb
    have e:=(mem_filter.mp hb).2
    unfold weight at e
    exact mem_biUnion.mpr ⟨_,mem_range.mpr (by omega),mem_objects.mpr rfl⟩
  · intro a ha b hb eq
    have ea:=(mem_filter.mp ha).2;have eb:=(mem_filter.mp hb).2
    unfold weight at ea eb
    rw [eq] at ea
    have e : Nat.unpair a=Nat.unpair b := Prod.ext (by omega) eq
    simpa only [Nat.pair_unpair] using congrArg (fun x : ℕ×ℕ => Nat.pair x.1 x.2) e
  · intro t ht
    obtain ⟨k,hk,ht⟩:=mem_biUnion.mp ht
    have le:=mem_range.mp hk
    have e:=mem_objects.mp ht
    let b:=Nat.pair (n-k) t
    have w : weight b=n+1 := by rw [weight_pair,e];omega
    exact ⟨b,mem_filter.mpr ⟨mem_pool.mpr w.le,w⟩,by simp [b]⟩

theorem first_difference (n : ℕ) : branchCount (n+1)-branchCount n=objectCount n := by
  rw [branch_cumulative,sum_range_succ]
  cases n with
  | zero => simp [branchCount,branchPool]
  | succ n => rw [branch_cumulative];omega

end
end Conjectures.SetGrammar
