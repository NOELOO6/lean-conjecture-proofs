import RamseyBridge

namespace Erdos778
open OMA.S_erdos_778

abbrev EdgePerm {n : ℕ} (p : Equiv.Perm (Fin n)) : Sym2 (Fin n) ≃ Sym2 (Fin n) where
  toFun := Sym2.map p
  invFun := Sym2.map p.symm
  left_inv := by rintro ⟨x,y⟩; simp
  right_inv := by rintro ⟨x,y⟩; simp

def mapBoard {n : ℕ} (p : Equiv.Perm (Fin n)) (s : Finset (Sym2 (Fin n))) :=
  s.map (EdgePerm p).toEmbedding

@[simp] theorem mem_mapBoard {n : ℕ} (p : Equiv.Perm (Fin n)) {s : Finset (Sym2 (Fin n))} {e} :
    EdgePerm p e ∈ mapBoard p s ↔ e ∈ s := by
  exact Finset.mem_map' _

@[simp] theorem mapBoard_insert {n : ℕ} (p : Equiv.Perm (Fin n))
    (s : Finset (Sym2 (Fin n))) (e) :
    mapBoard p (insert e s) = insert (EdgePerm p e) (mapBoard p s) := by
  simp [mapBoard]

@[simp] theorem mapBoard_card {n : ℕ} (p : Equiv.Perm (Fin n)) (s : Finset (Sym2 (Fin n))) :
    (mapBoard p s).card = s.card := by simp [mapBoard]

@[simp] theorem mapBoard_cancel {n : ℕ} (p : Equiv.Perm (Fin n)) (s : Finset (Sym2 (Fin n))) :
    mapBoard p.symm (mapBoard p s) = s := by
  ext e
  change e ∈ (mapBoard p s).map (EdgePerm p.symm).toEmbedding ↔ _
  rw [Finset.mem_map_equiv]
  exact mem_mapBoard p

theorem cliqueSize_map_ge {n : ℕ} (p : Equiv.Perm (Fin n)) (S : Finset (Sym2 (Fin n))) :
    cliqueSize S ≤ cliqueSize (mapBoard p S) := by
  apply Finset.sup_le
  intro t ht
  apply Finset.le_sup_of_le (b := t.map p.toEmbedding)
  · apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_powerset.mpr (Finset.subset_univ _), ?_⟩
    intro a ha b hb hne
    obtain ⟨x,hx,rfl⟩ := Finset.mem_map.mp ha
    obtain ⟨y,hy,rfl⟩ := Finset.mem_map.mp hb
    apply (mem_mapBoard p (e := s(x,y))).mpr
    apply (Finset.mem_filter.mp ht).2 x hx y hy
    exact fun heq => hne (congrArg p heq)
  · simp

@[simp] theorem cliqueSize_mapBoard {n : ℕ} (p : Equiv.Perm (Fin n)) (s : Finset (Sym2 (Fin n))) :
    cliqueSize (mapBoard p s) = cliqueSize s := by
  apply le_antisymm _ (cliqueSize_map_ge p s)
  simpa using cliqueSize_map_ge p.symm (mapBoard p s)

@[simp] theorem mem_edges_map {n : ℕ} (p : Equiv.Perm (Fin n)) (e : Sym2 (Fin n)) :
    EdgePerm p e ∈ edges n ↔ e ∈ edges n := by
  simp [edges,EdgePerm,Sym2.isDiag_map p.injective]

@[simp] theorem mem_free_map {n : ℕ} (p : Equiv.Perm (Fin n)) (R B : Finset (Sym2 (Fin n)))
    (e : Sym2 (Fin n)) :
    EdgePerm p e ∈ edges n \ (mapBoard p R ∪ mapBoard p B) ↔ e ∈ edges n \ (R ∪ B) := by
  simp only [Finset.mem_sdiff, Finset.mem_union, mem_edges_map, mem_mapBoard]

/-- The ordinary two-colour game with target a red four-clique is invariant
under any relabelling of the vertices. -/
theorem forcesFour_map {n : ℕ} (p : Equiv.Perm (Fin n)) (m : ℕ)
    (R B : Finset (Sym2 (Fin n))) :
    ForcesFour m R B → ForcesFour m (mapBoard p R) (mapBoard p B) := by
  induction m generalizing R B with
  | zero => simpa only [ForcesFour,cliqueSize_mapBoard] using id
  | succ m ih =>
    rw [ForcesFour,ForcesFour,mapBoard_card,mapBoard_card]
    split
    · rintro ⟨e,he,h⟩
      exact ⟨EdgePerm p e,(mem_free_map p R B e).mpr he,by simpa using ih _ _ h⟩
    · intro h a ha
      obtain ⟨e,rfl⟩ := (EdgePerm p).surjective a
      simpa using ih _ _ (h e ((mem_free_map p R B e).mp ha))

#print axioms forcesFour_map
end Erdos778
