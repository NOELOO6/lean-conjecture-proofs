module

public import Conjectures.RookExtensions

/-! # Inclusion–exclusion for a forbidden board -/

@[expose] public section
namespace Conjectures.Rook
open Finset Equiv
noncomputable section

variable {ι α : Type*} [DecidableEq ι] [Fintype α] [DecidableEq α]

def compatible (r c : ι → α) (s : Finset ι) : Prop :=
  Set.InjOn r s ∧ Set.InjOn c s

def avoiding (s : Finset ι) (r c : ι → α) :=
  (Finset.univ : Finset (Equiv.Perm α)).filter fun π => ∀ i∈s, π (r i)≠c i

def event (r c : ι → α) (i : ι) :=
  (Finset.univ : Finset (Equiv.Perm α)).filter fun π => π (r i)=c i

private theorem all_events (s : Finset ι) (r c : ι → α) (π : Equiv.Perm α) :
    π∈s.inf (event r c) ↔ ∀ i∈s, π (r i)=c i := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih => simp [event,ih]

private theorem all_avoided (s : Finset ι) (r c : ι → α) :
    avoiding s r c=s.inf (fun i => (event r c i)ᶜ) := by
  ext π
  simp only [avoiding,mem_filter,mem_univ,true_and]
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih => simp [ih,event]

private def restricted {s : Finset ι} {r : ι → α} (hr : Set.InjOn r s) : ↥s ↪ α :=
  ⟨fun i => r i,fun i j h => Subtype.ext (hr i.2 j.2 h)⟩

theorem matching_card (s : Finset ι) (r c : ι → α) (h : compatible r c s) :
    (s.inf (event r c)).card=(Fintype.card α-s.card).factorial := by
  let e : ↥(s.inf (event r c)) ≃ Ext (restricted h.1) (restricted h.2) :=
    Equiv.subtypeEquivProp (funext fun π => propext <| (all_events _ _ _ _).trans <| by
      constructor
      · exact fun h i => h i i.2
      · exact fun h i hi => h ⟨i,hi⟩)
  have hcard := (Nat.card_congr e).trans (extensions_card (restricted h.1) (restricted h.2))
  simpa using hcard

omit [DecidableEq ι] [Fintype α] [DecidableEq α] in
theorem compatible_of_hit {s : Finset ι} {r c : ι → α}
    (hinj : Set.InjOn (fun i => (r i,c i)) s) {π : Equiv.Perm α}
    (h : ∀ i∈s, π (r i)=c i) : compatible r c s := by
  constructor
  · intro i hi j hj he
    apply hinj hi hj
    exact Prod.ext he ((h i hi).symm.trans ((congrArg π he).trans (h j hj)))
  · intro i hi j hj he
    apply hinj hi hj
    exact Prod.ext (π.injective ((h i hi).trans (he.trans (h j hj).symm))) he

open scoped Classical in
theorem inclusion (s : Finset ι) (r c : ι → α) (hi : Set.InjOn (fun i => (r i,c i)) s) :
    ((avoiding s r c).card:ℤ)=
      ∑ t ∈ s.powerset.filter (compatible r c),
        (-1:ℤ)^t.card*((Fintype.card α-t.card).factorial:ℤ) := by
  classical
  rw [all_avoided,Finset.inclusion_exclusion_card_inf_compl,Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro t ht
  by_cases h : compatible r c t
  · simp [h,matching_card t r c h]
  · have he : t.inf (event r c)=∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro π hp
      exact h (compatible_of_hit (hi.mono (Finset.mem_powerset.mp ht)) ((all_events _ _ _ _).mp hp))
    simp [h,he]

end
end Conjectures.Rook
