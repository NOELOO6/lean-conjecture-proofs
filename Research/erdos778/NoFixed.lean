import Interface

namespace Erdos778

/-- The four-vertex sets that contain a particular numbered edge of the nine-vertex board. -/
def foursThrough (i : EI) : Finset CI := Finset.univ.filter fun c => (fourMask c).testBit i

private theorem single_count : ∀ i : EI, (foursThrough i).card = 21 := by decide +kernel

private theorem pair_count : ∀ i j : EI, i ≠ j → ((foursThrough i) ∩ (foursThrough j)).card ≤ 6 := by
  decide +kernel

/-- Even allowing pairs to overlap, seventeen pairs and one blue edge leave at least three
four-vertex sets uncovered. Bob has exactly seventeen free pairs after the opening exchange. -/
theorem three_uncovered (blue : EI) (pairs : Finset (EI × EI)) (hsize : pairs.card ≤ 17)
    (hdiff : ∀ p ∈ pairs, p.1 ≠ p.2) :
    3 ≤ (Finset.univ \ (foursThrough blue ∪
      pairs.biUnion (fun p => foursThrough p.1 ∩ foursThrough p.2))).card := by
  classical
  let fam := fun p : EI × EI => foursThrough p.1 ∩ foursThrough p.2
  have hunion : (pairs.biUnion fam).card ≤ pairs.card * 6 := calc
    _ ≤ ∑ p ∈ pairs, (fam p).card := Finset.card_biUnion_le
    _ ≤ ∑ _p ∈ pairs, 6 := Finset.sum_le_sum (fun p hp => pair_count p.1 p.2 (hdiff p hp))
    _ = _ := by simp
  have hboth := Finset.card_union_le (foursThrough blue) (pairs.biUnion fam)
  rw [single_count] at hboth
  change 3 ≤ (Finset.univ \ (foursThrough blue ∪ pairs.biUnion fam)).card
  rw [Finset.card_sdiff_of_subset (Finset.subset_univ _),Finset.card_univ,Fintype.card_fin]
  omega

#print axioms three_uncovered
end Erdos778
