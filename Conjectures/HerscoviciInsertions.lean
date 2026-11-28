module

public import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
public import Mathlib.Data.Fin.Embedding
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Tactic

/-! # Herscovici's generalized permutations

A history starts with the sole tile 1. At each stage it inserts the new
largest tile in a gap. A plain tile may occupy any gap; an up or down
tile may precede any existing tile. The five disjoint cases below are,
in order, plain first, plain internal, plain last, down and up.
The history recovers the final decorated word uniquely by insertion;
deleting the largest tile recovers its predecessor and insertion slot.

The ascent set implements Rules 1–5 in Herscovici (arXiv:2007.13205).
All indices in the ascent sets are zero based.
-/

@[expose] public section
namespace Conjectures.Herscovici
open Finset
noncomputable section

abbrev Slot (n : ℕ) := (Unit ⊕ Fin n) ⊕ (Unit ⊕ (Fin (n+1) ⊕ Fin (n+1)))

def History : ℕ → Type
  | 0 => Unit
  | n+1 => History n × Slot n

instance historyFintype (n : ℕ) : Fintype (History n) := by
  induction n with
  | zero => exact inferInstanceAs (Fintype Unit)
  | succ n ih => exact inferInstanceAs (Fintype (History n × Slot n))

def cut {n : ℕ} : Slot n → Fin (n+1)
  | .inl (.inl _) => 0
  | .inl (.inr i) => i.succ
  | .inr (.inl _) => Fin.last n
  | .inr (.inr (.inl i)) => i
  | .inr (.inr (.inr i)) => i

def adds {n : ℕ} (s : Finset (Fin n)) : Slot n → Bool
  | .inl (.inl _) => false
  | .inl (.inr i) => decide (i∉s)
  | .inr (.inl _) => true
  | .inr (.inr (.inl _)) => false
  | .inr (.inr (.inr _)) => true

def extend {n : ℕ} (s : Finset (Fin n)) (g : Slot n) : Finset (Fin (n+1)) :=
  let shifted := s.map (cut g).succAboveEmb
  if adds s g then insert (cut g) shifted else shifted

def ascents : (n : ℕ) → History n → Finset (Fin n)
  | 0,_ => ∅
  | n+1,h => extend (ascents n h.1) h.2

theorem extend_card {n : ℕ} (s : Finset (Fin n)) (g : Slot n) :
    (extend s g).card=if adds s g then s.card+1 else s.card := by
  have miss : cut g ∉ s.map (cut g).succAboveEmb := by
    rintro h
    obtain ⟨i,_,hi⟩ := mem_map.mp h
    exact (Fin.succAbove_ne _ _) hi
  unfold extend
  by_cases h : adds s g <;> simp [h,miss]

theorem split_gaps {A : Type*} [AddCommMonoid A] {n : ℕ} (s : Finset (Fin n)) (x y : A) :
    (∑ j : Fin n, if j∈s then x else y)=s.card • x+(n-s.card) • y := by
  classical
  rw [sum_ite]
  have h₁ : univ.filter (fun j => j∈s)=s := by ext; simp
  have h₂ : univ.filter (fun j => j∉s)=sᶜ := by ext; simp
  rw [h₁,h₂,sum_const,sum_const,card_compl,Fintype.card_fin]

theorem insertion_sum {A : Type*} [AddCommMonoid A] {n : ℕ}
    (s : Finset (Fin n)) (f : ℕ → A) :
    (∑ g : Slot n, f (extend s g).card)=
    (n+2+s.card) • f s.card + (2*n+2-s.card) • f (s.card+1) := by
  classical
  simp only [extend_card,Fintype.sum_sum_type,adds,Finset.sum_const,Finset.card_univ,
    Fintype.card_fin,Fintype.card_unique,Bool.false_eq_true,if_false,if_true,decide_eq_true_eq]
  have swap (i : Fin n) : f (if i∉s then s.card+1 else s.card)=
      if i∈s then f s.card else f (s.card+1) := by by_cases h : i∈s <;> simp [h]
  simp_rw [swap]
  rw [split_gaps]
  have h := s.card_le_univ
  rw [Fintype.card_fin] at h
  rw [show 2*n+2-s.card=(n-s.card)+(n+1)+1 by omega,
    show n+2+s.card=(n+1)+1+s.card by omega]
  simp only [add_nsmul,one_nsmul]
  abel

end
end Conjectures.Herscovici
