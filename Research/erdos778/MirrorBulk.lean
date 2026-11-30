import Mathlib.Combinatorics.SimpleGraph.Clique

namespace Erdos778

/-- If every red edge except an internal transposition has a blue mirror, deleting at
most one vertex from any red clique leaves a set whose mirror is a blue clique. -/
theorem mirror_bulk_clique {V : Type*} [DecidableEq V] (red blue : SimpleGraph V)
    (p : V ≃ V) (hp : Function.Involutive p)
    (separate : ∀ x y, red.Adj x y → ¬blue.Adj x y)
    (mirror : ∀ x y, red.Adj x y → p x ≠ y → blue.Adj (p x) (p y))
    (Q : Finset V) (clique : red.IsClique (Q : Set V)) :
    ∃ S : Finset V, S ⊆ Q ∧ Q.card ≤ S.card + 1 ∧
      blue.IsClique ((S.map p.toEmbedding : Finset V) : Set V) := by
  classical
  have mapped (S : Finset V) (sub : S ⊆ Q)
      (avoid : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → p x ≠ y) :
      blue.IsClique ((S.map p.toEmbedding : Finset V) : Set V) := by
    intro u hu v hv huv
    obtain ⟨x,hx,rfl⟩ := Finset.mem_map.mp hu
    obtain ⟨y,hy,rfl⟩ := Finset.mem_map.mp hv
    have hxy : x ≠ y := fun eq => huv (congrArg _ eq)
    exact mirror x y (clique (sub hx) (sub hy) hxy) (avoid x hx y hy hxy)
  by_cases h : ∃ a ∈ Q, p a ∈ Q ∧ a ≠ p a
  · obtain ⟨a,ha,hpa,hne⟩ := h
    refine ⟨Q.erase a,Finset.erase_subset _ _,?_,mapped _ (Finset.erase_subset _ _) ?_⟩
    · rw [Finset.card_erase_of_mem ha]; have := Finset.card_pos.mpr ⟨a,ha⟩; omega
    · intro x hx y hy hxy hpx
      obtain ⟨hxa,hxQ⟩ := Finset.mem_erase.mp hx
      obtain ⟨hya,hyQ⟩ := Finset.mem_erase.mp hy
      have hxpa : x ≠ p a := by
        intro e
        apply hya
        rw [← hpx,e,hp]
      have hypa : y ≠ p a := fun e => hxa (p.injective (hpx.trans e))
      have redCross := clique ha hxQ (Ne.symm hxa)
      have blueCross := mirror a x redCross (Ne.symm hxpa)
      rw [hpx] at blueCross
      exact separate (p a) y (clique hpa hyQ (Ne.symm hypa)) blueCross
  · refine ⟨Q,Finset.Subset.rfl,by omega,mapped _ (Finset.Subset.rfl) ?_⟩
    intro x hx y hy hxy he
    exact h ⟨x,hx,he ▸ hy,fun eq => hxy (eq.trans he)⟩

#print axioms mirror_bulk_clique
end Erdos778
