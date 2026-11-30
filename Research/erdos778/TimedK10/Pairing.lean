import RamseyBridge

namespace Erdos778
open OMA.S_erdos_778

abbrev available {n : ℕ} (R B : Finset (Sym2 (Fin n))) := edges n \ (R ∪ B)

theorem mem_available {n : ℕ} {R B : Finset (Sym2 (Fin n))} {x : Sym2 (Fin n)} :
    x ∈ available R B ↔ x ∈ edges n ∧ x ∉ R ∧ x ∉ B := by
  simp [available]

/-- A response pairing covers every still possible red four-clique. -/
structure PairInvariant {n : ℕ} (R B : Finset (Sym2 (Fin n)))
    (mate : Sym2 (Fin n) → Sym2 (Fin n)) : Prop where
  inv : Function.Involutive mate
  step : ∀ e ∈ available R B, mate e ∈ available R B ∧ mate e ≠ e
  block : ∀ T : Finset (Sym2 (Fin n)), 4 ≤ cliqueSize T → Disjoint T B →
    ∃ x ∈ T, mate x ∈ T ∧ x ∈ available R B

theorem PairInvariant.after {n : ℕ} {R B : Finset (Sym2 (Fin n))} {mate}
    (p : PairInvariant R B mate) {e} (he : e ∈ available R B) :
    PairInvariant (insert e R) (insert (mate e) B) mate := by
  refine ⟨p.inv, ?_, ?_⟩
  · intro x hx
    have hx' := mem_available.mp hx
    simp only [Finset.mem_insert, not_or] at hx'
    obtain ⟨hm, hne⟩ := p.step x (mem_available.mpr ⟨hx'.1,hx'.2.1.2,hx'.2.2.2⟩)
    have ha : mate x ≠ e := fun h => hx'.2.2.1 (by rw [← h, p.inv x])
    have hb : mate x ≠ mate e := fun h => hx'.2.1.1 (p.inv.injective h)
    refine ⟨mem_available.mpr ?_,hne⟩
    simp only [Finset.mem_insert, not_or]
    exact ⟨(mem_available.mp hm).1,⟨ha,(mem_available.mp hm).2.1⟩,
        ⟨hb,(mem_available.mp hm).2.2⟩⟩
  · intro T hT hd
    have hb : Disjoint T B := Finset.disjoint_left.mpr fun a ha hab =>
      Finset.disjoint_left.mp hd ha (Finset.mem_insert_of_mem hab)
    have hn : mate e ∉ T := fun hm =>
      Finset.disjoint_left.mp hd hm (Finset.mem_insert_self _ _)
    obtain ⟨x, hx, hmx, hfree⟩ := p.block T hT hb
    refine ⟨x, hx, hmx, mem_available.mpr ?_⟩
    have hxne : x ≠ e := by rintro rfl; exact hn hmx
    have hxnm : x ≠ mate e := by rintro rfl; exact hn hx
    simp only [Finset.mem_insert, not_or]
    exact ⟨(mem_available.mp hfree).1,⟨hxne,(mem_available.mp hfree).2.1⟩,
          ⟨hxnm,(mem_available.mp hfree).2.2⟩⟩

/-- After any number of complete rounds a covering response pairing prevents
Alice from forcing a red four-clique in the registered game. -/
theorem pairing_blocks {n : ℕ} (k : ℕ) (R B : Finset (Sym2 (Fin n)))
    (mate : Sym2 (Fin n) → Sym2 (Fin n)) (p : PairInvariant R B mate)
    (hd : Disjoint R B) (hc : R.card = B.card) :
    ¬ ForcesFour (2*k) R B := by
  induction k generalizing R B with
  | zero =>
    intro h
    obtain ⟨x, hx, _, hf⟩ := p.block R h hd
    exact (mem_available.mp hf).2.1 hx
  | succ k ih =>
    intro h
    rw [show 2*(k+1) = (2*k+1)+1 by omega, ForcesFour, if_pos hc] at h
    obtain ⟨e, he, h⟩ := h
    obtain ⟨hme, hne⟩ := p.step e he
    have he' := mem_available.mp he
    have hm' := mem_available.mp hme
    have hturn : (insert e R).card ≠ B.card := by
      rw [Finset.card_insert_of_notMem he'.2.1, hc]; omega
    rw [ForcesFour, if_neg hturn] at h
    have hmfree : mate e ∈ available (insert e R) B := mem_available.mpr
      ⟨hm'.1,by simpa only [Finset.mem_insert,not_or] using And.intro hne hm'.2.1,hm'.2.2⟩
    apply ih (insert e R) (insert (mate e) B) (p.after he) _ _ (h _ hmfree)
    · rw [Finset.disjoint_left] at hd ⊢
      intro x hx hy
      rcases Finset.mem_insert.mp hx with rfl | hx
      · rcases Finset.mem_insert.mp hy with heq | hy
        · exact hne heq.symm
        · exact he'.2.2 hy
      · rcases Finset.mem_insert.mp hy with rfl | hy
        · exact hm'.2.1 hx
        · exact hd hx hy
    · rw [Finset.card_insert_of_notMem he'.2.1,Finset.card_insert_of_notMem hm'.2.2,hc]

/-- Exactly the six non-diagonal pairs from a given four-vertex set. -/
def cliqueEdges {n : ℕ} (s : Finset (Fin n)) : Finset (Sym2 (Fin n)) :=
  (edges n).filter fun e => ∀ v ∈ e, v ∈ s

theorem exists_four_edges {n : ℕ} {T : Finset (Sym2 (Fin n))} (h : 4 ≤ cliqueSize T) :
    ∃ s : Finset (Fin n), s.card = 4 ∧ cliqueEdges s ⊆ T := by
  obtain ⟨t, ht, hsize⟩ := (Finset.le_sup_iff (by decide : (⊥ : ℕ) < 4)).mp h
  obtain ⟨s, hst, hs⟩ := Finset.exists_subset_card_eq hsize
  refine ⟨s, hs, ?_⟩
  rintro ⟨x,y⟩ he
  obtain ⟨hxy, hmem⟩ := Finset.mem_filter.mp he
  apply (Finset.mem_filter.mp ht).2 x (hst (hmem x (by simp))) y (hst (hmem y (by simp)))
  simpa [edges,Sym2.mk_isDiag_iff] using hxy

/-- A finite list of tests, one per four-element vertex set, suffices for the
clique condition in the pairing invariant. -/
theorem pairing_of_four_tests {n : ℕ} {R B : Finset (Sym2 (Fin n))} {mate}
    (hinv : Function.Involutive mate)
    (hstep : ∀ e ∈ available R B, mate e ∈ available R B ∧ mate e ≠ e)
    (hcover : ∀ s : Finset (Fin n), s.card = 4 → Disjoint (cliqueEdges s) B →
      ∃ x ∈ cliqueEdges s, mate x ∈ cliqueEdges s ∧ x ∈ available R B) :
    PairInvariant R B mate := by
  refine ⟨hinv, hstep, ?_⟩
  intro T ht hd
  obtain ⟨s,hs,hsub⟩ := exists_four_edges ht
  obtain ⟨x,hx,hm,hf⟩ := hcover s hs (Finset.disjoint_left.mpr
    fun a ha hb => Finset.disjoint_left.mp hd (hsub ha) hb)
  exact ⟨x,hsub hx,hsub hm,hf⟩

/-- Compose separately checked legal replies into a two-ply Breaker branch. -/
theorem round_blocks {n : ℕ} {k : ℕ} {R B : Finset (Sym2 (Fin n))}
    (hc : R.card = B.card)
    (replies : ∀ e ∈ available R B, ∃ f ∈ available (insert e R) B,
      ¬ ForcesFour k (insert e R) (insert f B)) : ¬ ForcesFour (k+2) R B := by
  rw [ForcesFour, if_pos hc]
  rintro ⟨e, he, h⟩
  obtain ⟨f,hf,hr⟩ := replies e he
  have hturn : (insert e R).card ≠ B.card := by
    rw [Finset.card_insert_of_notMem (mem_available.mp he).2.1,hc]; omega
  rw [ForcesFour, if_neg hturn] at h
  exact hr (h f hf)

#print axioms pairing_blocks
#print axioms pairing_of_four_tests
#print axioms round_blocks
end Erdos778
