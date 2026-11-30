import NineTree

namespace Erdos778
open OMA.S_erdos_778

theorem bob_wins_nine : ¬ AliceForces (edges 9).card (∅ : Finset (Sym2 (Fin 9))) ∅ := by
  apply nine_of_blocking
  have hc : (edges 9).card = 36 := by decide +kernel
  have he : decode 0 = ∅ := by decide +kernel
  rw [hc]
  simpa only [he] using (show ¬ ForcesFour 36 (decode 0) (decode 0) from node_0_0)
#print axioms bob_wins_nine
end Erdos778
