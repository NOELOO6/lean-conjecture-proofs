import CensusAnchorFrom110592To114688Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom110592To114688
theorem tile110592 : (25193471999:ℕ).primeCounting=1100066935 := by
  have h:=sound 1086 (by decide)
  have coords : (rows 1086).x=25193471999 ∧ (rows 1086).p=158699 ∧ (rows 1086).val=1100052359 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (158699:ℕ).primeCounting=(158724:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 158699 (by decide),←DirectIn15Rank14Grid50.ranks 158724 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 158699≤158724) flat 25193471999).symm.trans h.symm
  have small : (158724:ℕ).primeCounting=14577 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile114688 : (25696788479:ℕ).primeCounting=1121071496 := by
  have h:=sound 2207 (by decide)
  have coords : (rows 2207).x=25696788479 ∧ (rows 2207).p=160253 ∧ (rows 2207).val=1121056790 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (160253:ℕ).primeCounting=(160302:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 160253 (by decide),←DirectIn15Rank14Grid50.ranks 160302 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 160253≤160302) flat 25696788479).symm.trans h.symm
  have small : (160302:ℕ).primeCounting=14707 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom110592To114688
#print axioms FiroozCount.CensusAnchorFrom110592To114688.tile110592
#print axioms FiroozCount.CensusAnchorFrom110592To114688.tile114688
