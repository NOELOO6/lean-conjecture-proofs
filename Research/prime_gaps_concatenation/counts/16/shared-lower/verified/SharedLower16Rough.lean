import ByteTree14P52480W64End
import SharedLower16Shape
import SharedLower16LeafDone
import SharedLower16RankDone
import SharedLower16GridDone
import SharedLower16GapDone
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower16
theorem admissible : GapSound gate := by
  apply prevGate_sound Lmo16.numeric_rank_ok
  intro q h active
  have t:=allGap q (by omega)
  simpa only [gapTest,active,decide_false,Bool.false_or] using t
theorem loss_valid (i : ℕ) (hi : i<2780001) : (deletions i).Valid := by
  by_cases hr : i<1800836
  · exact deletion_rank_check_ok (deletions i) ByteTree14P52480W64.good Lmo16.numeric_rank_ok Lmo16.index_actual (allRank i hr)
  · have h:=deletion_atlas_check_ok _ DirectAtlasGrid1000.valid Lmo16.numeric_rank_ok Lmo16.index_actual (allGrid (i-1800836) (by omega))
    have eq : 1800836+(i-1800836)=i := by omega
    simpa only [eq] using h
theorem rough : phi 9999999999999999 (215443:ℕ).factorial=460465621186423 := by
  have h:=root_of_entries admissible (fun j hj=>receipt_ok DirectIn16Rank14Grid1000.leaves (terms j) (of_decide_eq_true (allLeaf j hj)))
    loss_valid
  exact h
end FiroozCount.SharedLower16
#print axioms FiroozCount.SharedLower16.rough
