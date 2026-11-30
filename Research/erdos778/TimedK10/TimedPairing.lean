import Pairing
namespace Erdos778
open OMA.S_erdos_778

structure TimedCover {n : ℕ} (k : ℕ) (R B : Finset (Sym2 (Fin n))) (m : Sym2 (Fin n) → Sym2 (Fin n)) : Prop where
  inv : Function.Involutive m
  cover : ∀ s : Finset (Fin n), s.card = 4 → Disjoint (cliqueEdges s) B →
    ((cliqueEdges s) \ R).card ≤ k →
    ∃ x ∈ cliqueEdges s, m x ∈ cliqueEdges s ∧ x ∈ available R B ∧
      m x ∈ available R B ∧ m x ≠ x

private theorem free_red {n} (R B : Finset (Sym2 (Fin n))) e :
    available (insert e R) B = (available R B).erase e := by
  ext x
  simp only [mem_available,Finset.mem_erase,Finset.mem_insert]
  tauto

private theorem free_blue {n} (R B : Finset (Sym2 (Fin n))) f :
    available R (insert f B) = (available R B).erase f := by
  ext x
  simp only [mem_available,Finset.mem_erase,Finset.mem_insert]
  tauto

private theorem TimedCover.after {n k} {R B : Finset (Sym2 (Fin n))} {m}
    (p : TimedCover (k+1) R B m) {e f} (response : m e ∈ available R B → m e ≠ e → f = m e) :
    TimedCover k (insert e R) (insert f B) m := by
  refine ⟨p.inv,?_⟩
  intro s hcard hdis hsize
  set F := cliqueEdges s
  have hd : Disjoint F B := Finset.disjoint_left.mpr fun x hx hb =>
    Finset.disjoint_left.mp hdis hx (Finset.mem_insert_of_mem hb)
  have fmiss : f ∉ F := fun hf => Finset.disjoint_left.mp hdis hf (Finset.mem_insert_self _ _)
  have sub : F \ R ⊆ insert e (F \ insert e R) := by
    intro x hx
    by_cases h : x=e
    · simp [h]
    · refine Finset.mem_insert_of_mem (Finset.mem_sdiff.mpr ⟨(Finset.mem_sdiff.mp hx).1,?_⟩)
      simpa only [Finset.mem_insert,not_or] using And.intro h (Finset.mem_sdiff.mp hx).2
  have room : (F \ R).card ≤ k+1 :=
    (Finset.card_le_card sub).trans ((Finset.card_insert_le _ _).trans (by omega))
  obtain ⟨x,hx,hy,hfree,hmfree,hne⟩ := p.cover s hcard hd room
  have xne : x ≠ e := by
    rintro rfl
    exact fmiss ((response hmfree hne).symm ▸ hy)
  have yne : m x ≠ e := by
    rintro rfl
    have := response (by simpa only [p.inv x] using hfree)
      (by simpa only [p.inv x] using hne.symm)
    exact fmiss (by simpa only [this,p.inv x] using hx)
  have keep (z : Sym2 (Fin n)) (hz : z ∈ F) (hf : z ∈ available R B) (hze : z ≠ e) :
      z ∈ available (insert e R) (insert f B) := by
    rw [free_blue,free_red]
    exact Finset.mem_erase.mpr ⟨fun h => fmiss (h ▸ hz), Finset.mem_erase.mpr ⟨hze,hf⟩⟩
  exact ⟨x,hx,hy,keep x hx hfree xne,keep _ hy hmfree yne,hne⟩

theorem timed_blocks {n : ℕ} (k : ℕ) (R B : Finset (Sym2 (Fin n))) (m)
    (p : TimedCover k R B m) (hd : Disjoint R B) (hc : R.card=B.card)
    (hroom : 2*k ≤ (available R B).card) : ¬ ForcesFour (2*k) R B := by
  induction k generalizing R B with
  | zero =>
    intro h
    obtain ⟨s,hs,hsub⟩ := exists_four_edges h
    have hz : (cliqueEdges s \ R).card ≤ 0 := by
      rw [Finset.sdiff_eq_empty_iff_subset.mpr hsub]; simp
    obtain ⟨x,hx,_,hf,_,_⟩ := p.cover s hs (Finset.disjoint_left.mpr
      fun x hx hb => Finset.disjoint_left.mp hd (hsub hx) hb) hz
    exact (mem_available.mp hf).2.1 (hsub hx)
  | succ k ih =>
    rw [show 2*(k+1)=2*k+2 by omega]
    apply round_blocks hc
    intro e he
    have card1 : (available (insert e R) B).card = (available R B).card - 1 := by
      rw [free_red,Finset.card_erase_of_mem he]
    have hn : (available (insert e R) B).Nonempty := Finset.card_pos.mp (by omega)
    have choose : ∃ f ∈ available (insert e R) B, m e ∈ available R B → m e ≠ e → f = m e := by
      by_cases good : m e ∈ available R B ∧ m e ≠ e
      · exact ⟨m e,free_red R B e ▸ Finset.mem_erase.mpr ⟨good.2,good.1⟩,fun _ _ => rfl⟩
      · obtain ⟨f,hf⟩ := hn
        exact ⟨f,hf,fun a b => False.elim (good ⟨a,b⟩)⟩
    obtain ⟨f,hf,hresp⟩ := choose
    refine ⟨f,hf,ih _ _ (p.after hresp) ?_ ?_ ?_⟩
    · rw [Finset.disjoint_left] at hd ⊢
      intro x hx hy
      rcases Finset.mem_insert.mp hy with rfl | hy
      · exact (mem_available.mp hf).2.1 hx
      · rcases Finset.mem_insert.mp hx with rfl | hx
        · exact (mem_available.mp he).2.2 hy
        · exact hd hx hy
    · rw [Finset.card_insert_of_notMem (mem_available.mp he).2.1,
        Finset.card_insert_of_notMem (mem_available.mp hf).2.2,hc]
    · rw [free_blue,Finset.card_erase_of_mem hf,card1]; omega

#print axioms timed_blocks
end Erdos778
