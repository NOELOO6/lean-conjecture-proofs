module

public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.Data.Fintype.Perm
public import Mathlib.Data.Finite.Perm
public import Mathlib.Combinatorics.Enumerative.InclusionExclusion

/-! # Completing a partial permutation

Nonattacking rooks specify a bijection between their occupied rows and
columns. On the complementary sets the permutation is completely free.
-/

@[expose] public section
namespace Conjectures.Rook
noncomputable section
open Finset Equiv
variable {ι α : Type*}

abbrev Free (r : ι ↪ α) := {x : α // x ∉ Set.range r}
abbrev Ext (r c : ι ↪ α) := {π : Equiv.Perm α // ∀ i, π (r i)=c i}

def split (r : ι ↪ α) : ι ⊕ Free r ≃ α := by
  classical
  exact ((Equiv.ofInjective r r.injective).sumCongr (Equiv.refl _)).trans
    (Equiv.sumCompl (fun x => x∈Set.range r))

theorem split_used (r : ι ↪ α) (i : ι) : split r (.inl i)=r i := rfl
theorem split_free (r : ι ↪ α) (o : Free r) : split r (.inr o)=o.val := rfl

def assemble (r c : ι ↪ α) (e : Free r ≃ Free c) : Equiv.Perm α :=
  ((split r).symm.trans ((Equiv.refl ι).sumCongr e)).trans (split c)

theorem assemble_used (r c : ι ↪ α) (e : Free r ≃ Free c) (i : ι) :
    assemble r c e (r i)=c i := by
  have hi : (split r).symm (r i)=.inl i := (split r).symm_apply_eq.mpr (split_used r i).symm
  simp [assemble,hi,split_used]

theorem assemble_free (r c : ι ↪ α) (e : Free r ≃ Free c) (o : Free r) :
    assemble r c e o.val=(e o).val := by
  have hi : (split r).symm o.val=.inr o := (split r).symm_apply_eq.mpr (split_free r o).symm
  simp [assemble,hi,split_free]

def completion (r c : ι ↪ α) : (Free r ≃ Free c) ≃ Ext r c := by
  let φ (e : Free r ≃ Free c) : Ext r c := ⟨assemble r c e,assemble_used _ _ _⟩
  apply Equiv.ofBijective φ
  constructor
  · intro e e' h
    ext o
    have he := congrArg (fun π : Ext r c => π.val o.val) h
    simpa only [φ,assemble_free] using he
  · intro π
    have hf (x : α) : x∉Set.range r ↔ π.1 x∉Set.range c := by
      constructor
      · rintro hx ⟨i,hi⟩
        exact hx ⟨i,π.1.injective ((π.2 i).trans hi)⟩
      · rintro hx ⟨i,rfl⟩
        exact hx ⟨i,(π.2 i).symm⟩
    let e : Free r ≃ Free c := π.1.subtypeEquiv hf
    refine ⟨e,Subtype.ext (Equiv.ext fun x => ?_)⟩
    by_cases h : x∈Set.range r
    · obtain ⟨i,rfl⟩ := h
      exact (assemble_used r c e i).trans (π.2 i).symm
    · exact assemble_free r c e ⟨x,h⟩

theorem free_card [Fintype α] [Fintype ι] (r : ι ↪ α) :
    Nat.card (Free r)=Fintype.card α-Fintype.card ι := by
  classical
  change Nat.card ↥((Set.range r)ᶜ)=_
  rw [Nat.card_eq_fintype_card,Fintype.card_compl_set,Fintype.card_range]

theorem extensions_card [Fintype α] [Fintype ι] (r c : ι ↪ α) :
    Nat.card (Ext r c)=(Fintype.card α-Fintype.card ι).factorial := by
  classical
  let : Fintype (Free r) := Fintype.ofFinite _
  let : Fintype (Free c) := Fintype.ofFinite _
  have h : Fintype.card (Free r)=Fintype.card (Free c) := by
    rw [← Nat.card_eq_fintype_card,← Nat.card_eq_fintype_card,free_card,free_card]
  let e := Fintype.equivOfCardEq h
  rw [← Nat.card_congr (completion r c),Nat.card_eq_fintype_card,Fintype.card_equiv e,
    ← Nat.card_eq_fintype_card,free_card]

end
end Conjectures.Rook
