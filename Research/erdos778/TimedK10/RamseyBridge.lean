import OMAStatements.S_erdos_778
import Mathlib.Combinatorics.SimpleGraph.DegreeSum

/-! The Ramsey upper-bound argument below is adapted from the registered proof
`proofs/RamseyNumbers.ramsey_number_three_four.lean` in lefttosolve2/open-math-agents.
The original submission was by @TheWaler (#142) and a subsequent accepted version
  by @joshuadc11 (#13396). The transfer from a blocking strategy to the registered clique game is independent. -/
namespace Erdos778
open OMA.S_erdos_778 SimpleGraph

private def GraphRamsey (n a b : ℕ) : Prop :=
  ∀ G : SimpleGraph (Fin n), ¬ (G.CliqueFree a ∧ Gᶜ.CliqueFree b)

private theorem ramseyNine : GraphRamsey 9 3 4 := by
  classical
  have h6 : GraphRamsey 6 3 3 := by
    rintro K ⟨h1, h2⟩
    have hld (M : SimpleGraph (Fin 6)) (ha : M.CliqueFree 3) (hb : Mᶜ.CliqueFree 3) : M.degree 0 < 3 :=
      by_contra fun hd => hb.mono (not_lt.mp hd) (M.neighborFinset 0)
        ⟨by rw [M.coe_neighborFinset, M.isClique_compl]; exact M.isIndepSet_neighborSet_of_triangleFree ha 0, rfl⟩
    have := hld K h1 h2; have := hld Kᶜ h2 (by simpa using h1)
    rw [K.degree_compl, Fintype.card_fin] at this; omega
  rintro G ⟨hG, hGc⟩
  have hdeg (v : Fin 9) : G.degree v = 3 := by
    have hup : G.degree v < 4 := by_contra fun h =>
      hGc.mono (not_lt.mp h) (G.neighborFinset v)
        ⟨by rw [G.coe_neighborFinset, G.isClique_compl]; exact G.isIndepSet_neighborSet_of_triangleFree hG v, rfl⟩
    have hcu : Gᶜ.degree v < 6 := by_contra fun h => by
      obtain ⟨f, hf⟩ := Function.Embedding.exists_of_card_le_finset
        (α := Fin 6) (s := Gᶜ.neighborFinset v) (by simpa using not_lt.mp h)
      refine h6 (G.comap f) ⟨CliqueFree.comap (Embedding.comap f G).isContained hG, fun t ht => ?_⟩
      obtain ⟨a, b, c, hab, hac, hbc, _⟩ := is3Clique_iff.mp ht
      let ec := Embedding.complEquiv (Embedding.comap f G)
      refine hGc _ ((is3Clique_triple_iff.mpr
        ⟨ec.map_adj_iff.mpr hab, ec.map_adj_iff.mpr hac, ec.map_adj_iff.mpr hbc⟩).insert (a := v) ?_)
      intro w hw; simp only [Finset.mem_insert, Finset.mem_singleton] at hw
      rcases hw with rfl | rfl | rfl <;> exact (Gᶜ.mem_neighborFinset v _).mp (hf ⟨_, rfl⟩)
    rw [G.degree_compl, Fintype.card_fin] at hcu; omega
  have hsum := G.sum_degrees_eq_twice_card_edges
  simp [hdeg] at hsum; omega

private theorem card_le_cliqueSize {n : ℕ} {S : Finset (Sym2 (Fin n))}
    (t : Finset (Fin n)) (h : ∀ x ∈ t, ∀ y ∈ t, x ≠ y → s(x, y) ∈ S) :
    t.card ≤ cliqueSize S := by
  apply Finset.le_sup (f := Finset.card)
  exact Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr (Finset.subset_univ _), h⟩

theorem nine_terminal (R B : Finset (Sym2 (Fin 9)))
    (hcover : edges 9 ⊆ R ∪ B) (hwin : cliqueSize B < cliqueSize R) :
    4 ≤ cliqueSize R := by
  classical
  by_contra! hsmall
  let G := fromEdgeSet (B : Set (Sym2 (Fin 9)))
  apply ramseyNine G
  constructor
  · intro t ht
    have h := card_le_cliqueSize (S := B) t (by
      intro x hx y hy hxy
      exact (show s(x,y) ∈ B ∧ x ≠ y from ht.isClique hx hy hxy).1)
    rw [ht.card_eq] at h
    omega
  · intro t ht
    have h := card_le_cliqueSize (S := R) t (by
      intro x hx y hy hxy
      have hB := (SimpleGraph.compl_adj G x y).mp (ht.isClique hx hy hxy)
      have he : s(x, y) ∈ edges 9 := by simpa [edges, Sym2.mk_isDiag_iff] using hxy
      rcases Finset.mem_union.mp (hcover he) with hr | hb
      · exact hr
      · exact False.elim (hB.2 (show G.Adj x y from ⟨hb,hxy⟩)))
    rw [ht.card_eq] at h
    omega

/-- The same alternating game with Alice aiming only for a red four-clique. -/
def ForcesFour {n : ℕ} : ℕ → Finset (Sym2 (Fin n)) → Finset (Sym2 (Fin n)) → Prop
  | 0, R, _ => 4 ≤ cliqueSize R
  | m + 1, R, B =>
    if R.card = B.card then
      ∃ e ∈ edges n \ (R ∪ B), ForcesFour m (insert e R) B
    else
      ∀ e ∈ edges n \ (R ∪ B), ForcesFour m R (insert e B)

theorem nine_game_transfer (m : ℕ) (R B : Finset (Sym2 (Fin 9)))
    (hcount : (edges 9 \ (R ∪ B)).card = m) :
    AliceForces m R B → ForcesFour m R B := by
  induction m generalizing R B with
  | zero =>
    intro h
    apply nine_terminal R B _ h
    exact Finset.sdiff_eq_empty_iff_subset.mp (Finset.card_eq_zero.mp hcount)
  | succ m ih =>
    classical
    unfold AliceForces ForcesFour
    have count_after (e : Sym2 (Fin 9)) (he : e ∈ edges 9 \ (R ∪ B)) :
        ((edges 9 \ (R ∪ B)).erase e).card = m := by
      rw [Finset.card_erase_of_mem he,hcount]; omega
    split
    · rintro ⟨e, he, h⟩
      refine ⟨e, he, ih _ _ ?_ h⟩
      convert count_after e he using 2
      ext x
      simp only [Finset.mem_sdiff, Finset.mem_union, Finset.mem_insert, Finset.mem_erase]
      tauto
    · intro h e he
      apply ih _ _ _ (h e he)
      convert count_after e he using 2
      ext x
      simp only [Finset.mem_sdiff, Finset.mem_union, Finset.mem_insert, Finset.mem_erase]
      tauto

theorem nine_of_blocking
    (h : ¬ ForcesFour (edges 9).card (∅ : Finset (Sym2 (Fin 9))) ∅) :
    ¬ AliceForces (edges 9).card (∅ : Finset (Sym2 (Fin 9))) ∅ :=
  fun hA => h (nine_game_transfer _ _ _ (by simp) hA)

#print axioms nine_of_blocking
end Erdos778
