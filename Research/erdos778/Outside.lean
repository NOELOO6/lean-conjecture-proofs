import OMAStatements.S_erdos_778

namespace Erdos778
open OMA.S_erdos_778

/-- A blue clique and a strict bound on red cliques outside it settle the score,
for any board order and any two disjoint edge sets. -/
theorem outside_guard {n : ℕ} (R B : Finset (Sym2 (Fin n))) (hsep : Disjoint R B)
    (S : Finset (Fin n)) (blue : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → s(x,y) ∈ B)
    (guard : ∀ T : Finset (Fin n), Disjoint T S →
      (∀ x ∈ T, ∀ y ∈ T, x ≠ y → s(x,y) ∈ R) → T.card < S.card) :
    cliqueSize R ≤ cliqueSize B := by
  classical
  have hS : S.card ≤ cliqueSize B := by
    apply Finset.le_sup (f := Finset.card)
    exact Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr (Finset.subset_univ _),blue⟩
  apply le_trans _ hS
  unfold cliqueSize
  apply Finset.sup_le
  intro Q hQ
  have red := (Finset.mem_filter.mp hQ).2
  have one : (Q ∩ S).card ≤ 1 := by
    apply Finset.card_le_one.mpr
    intro x hx y hy
    by_contra hne
    obtain ⟨hxQ,hxS⟩ := Finset.mem_inter.mp hx
    obtain ⟨hyQ,hyS⟩ := Finset.mem_inter.mp hy
    exact (Finset.disjoint_left.mp hsep) (red x hxQ y hyQ hne) (blue x hxS y hyS hne)
  have rest := guard (Q \ S) Finset.sdiff_disjoint (fun x hx y hy h =>
    red x (Finset.mem_sdiff.mp hx).1 y (Finset.mem_sdiff.mp hy).1 h)
  have add := Finset.card_sdiff_add_card_inter Q S
  omega

#print axioms outside_guard
end Erdos778
