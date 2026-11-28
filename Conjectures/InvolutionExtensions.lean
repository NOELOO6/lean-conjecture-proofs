module

public import Conjectures.RookExtensions
public import Mathlib.Tactic

/-! # Completing a prescribed family of fixed points and transpositions

An involution specified on an embedded finite set is freely specified
by another involution on its complement. The construction uses actual
permutations and conjugation along the decomposition of the set.
-/

@[expose] public section
namespace Conjectures.Involution
open Finset Equiv Conjectures.Rook
noncomputable section
open scoped Classical
abbrev Inv (α : Type*) := {σ : Equiv.Perm α // Function.Involutive σ}
def number (n : ℕ) := Nat.card (Inv (Fin n))

def relabel {α β : Type*} (e : α ≃ β) : Inv α ≃ Inv β where
  toFun σ := ⟨e.permCongr σ.1, fun x => by simp only [Equiv.permCongr_apply,Equiv.symm_apply_apply,Equiv.apply_symm_apply]; rw [σ.2]; simp⟩
  invFun σ := ⟨e.symm.permCongr σ.1, fun x => by simp only [Equiv.permCongr_apply,Equiv.symm_apply_apply,Equiv.apply_symm_apply]; rw [σ.2]; simp⟩
  left_inv σ := Subtype.ext (by ext x; simp [Equiv.permCongr_apply])
  right_inv σ := Subtype.ext (by ext x; simp [Equiv.permCongr_apply])

theorem card_inv (α : Type*) [Finite α] : Nat.card (Inv α)=number (Nat.card α) := by
  exact Nat.card_congr (relabel (Finite.equivFin α))

variable {ι α : Type*}
abbrev Extends (r : ι ↪ α) (τ : Inv ι) := {σ : Inv α // ∀ i, σ.1 (r i)=r (τ.1 i)}

def patch (r : ι ↪ α) (τ : Inv ι) (φ : Inv (Free r)) : Inv α :=
  relabel (split r) ⟨τ.1.sumCongr φ.1, by rintro (i|x); exact congrArg Sum.inl (τ.2 i); exact congrArg Sum.inr (φ.2 x)⟩

theorem patch_used (r : ι ↪ α) (τ : Inv ι) (φ : Inv (Free r)) (i : ι) :
    (patch r τ φ).1 (r i)=r (τ.1 i) := by
  have e : (split r).symm (r i)=.inl i := (split r).symm_apply_eq.mpr (split_used r i).symm
  simp [patch,relabel,e,split_used]

theorem patch_free (r : ι ↪ α) (τ : Inv ι) (φ : Inv (Free r)) (x : Free r) :
    (patch r τ φ).1 x.val=(φ.1 x).val := by
  have e : (split r).symm x.val=.inr x := (split r).symm_apply_eq.mpr (split_free r x).symm
  simp [patch,relabel,e,split_free]

theorem free_iff (r : ι ↪ α) (τ : Inv ι) (σ : Extends r τ) (x : α) :
    x∉Set.range r ↔ σ.1.1 x∉Set.range r := by
  constructor
  · rintro h ⟨i,hi⟩
    apply h
    refine ⟨τ.1 i,?_⟩
    rw [←σ.2 i,hi,σ.1.2]
  · rintro h ⟨i,rfl⟩
    exact h ⟨τ.1 i,(σ.2 i).symm⟩

def completion (r : ι ↪ α) (τ : Inv ι) : Inv (Free r) ≃ Extends r τ := by
  let φ (s : Inv (Free r)) : Extends r τ := ⟨patch r τ s,patch_used r τ s⟩
  apply Equiv.ofBijective φ
  constructor
  · intro a b h
    apply Subtype.ext
    ext x
    have hh := congrArg (fun e : Extends r τ => e.1.1 x.val) h
    simpa only [φ,patch_free] using hh
  · intro σ
    let f : Inv (Free r) := ⟨σ.1.1.subtypeEquiv (free_iff r τ σ),
      fun x => Subtype.ext (σ.1.2 x.val)⟩
    refine ⟨f,Subtype.ext (Subtype.ext (Equiv.ext fun x => ?_))⟩
    by_cases h : x∈Set.range r
    · obtain ⟨i,rfl⟩ := h
      exact (patch_used r τ f i).trans (σ.2 i).symm
    · exact patch_free r τ f ⟨x,h⟩

theorem count_extensions [Fintype ι] [Fintype α] (r : ι ↪ α) (τ : Inv ι) :
    Nat.card (Extends r τ)=number (Fintype.card α-Fintype.card ι) := by
  rw [←Nat.card_congr (completion r τ),card_inv,free_card]

end
end Conjectures.Involution
