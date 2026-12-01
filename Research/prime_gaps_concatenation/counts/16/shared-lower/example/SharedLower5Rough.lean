import SharedLower5Shape
import SharedLower5LeafDone
import SharedLower5RankDone
import SharedLower5GridDone
import SharedLower5GapDone
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
theorem admissible : GapSound gate := by
  apply prevGate_sound Lmo5.small_rank_ok
  intro q h active
  have t:=allGap q (by omega)
  simpa only [gapTest,active,decide_false,Bool.false_or] using t
theorem loss_valid (i : ℕ) (hi : i<30) : (deletions i).Valid := by
  by_cases hr : i<29
  · exact deletion_rank_check_ok (deletions i) Loss5.ranks Lmo5.small_rank_ok Lmo5.index_actual (allRank i hr)
  · have h:=deletion_atlas_check_ok _ Atlas5.valid Lmo5.small_rank_ok Lmo5.index_actual (allGrid (i-29) (by omega))
    have eq : 29+(i-29)=i := by omega
    simpa only [eq] using h
theorem rough : phi 99999 (184:ℕ).factorial=10163 := by
  have h:=root_of_entries admissible (fun j hj=>receipt_ok Loss5.leaves (terms j) (of_decide_eq_true (allLeaf j hj)))
    loss_valid
  have same : Lmo5.smallRank 181=Lmo5.smallRank 184 := by decide +kernel
  rw [Lmo5.small_rank_ok 181 (by decide),Lmo5.small_rank_ok 184 (by decide)] at same
  exact (phi_flat (by decide : 181≤184) same 99999).symm.trans h
end FiroozCount.SharedLower5
#print axioms FiroozCount.SharedLower5.rough
