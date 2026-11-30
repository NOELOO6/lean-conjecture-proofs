import OddOrder.FeitThompson
import Conjectures.LabelledGroupComparison

/-!
# Jianing Song's labelled-group conjecture

The Feit–Thompson theorem supplies the remaining input to the enumeration
argument. The odd-order formalization is by Yawara Ishida and contributors.
See the accompanying verification script for the pinned revision.
-/

namespace OMA.S_oeis_a034383

/-- Eventually there are more group laws on a fixed set of size two to the
power r than on a fixed set with one additional element. -/
theorem labelled_groups_eventually :
    ∃ R : ℕ, ∀ r ≥ R, Nat.card (Group (Fin (2^r+1))) < Nat.card (Group (Fin (2^r))) := by
  apply GroupLabels.song_of_odd_solvable
  intro m B hm
  letI : Group (Fin m) := B
  exact OddOrder.feitThompson (by simpa only [Nat.card_fin] using hm)

#print axioms labelled_groups_eventually

end OMA.S_oeis_a034383
