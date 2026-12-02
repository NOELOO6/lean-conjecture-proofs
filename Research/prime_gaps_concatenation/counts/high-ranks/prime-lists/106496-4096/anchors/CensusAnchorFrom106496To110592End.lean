import CensusAnchorFrom106496To110592Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom106496To110592
theorem tile106496 : (24690155519:ℕ).primeCounting=1079042718 := by
  have h:=sound 1065 (by decide)
  have coords : (rows 1065).x=24690155519 ∧ (rows 1065).p=157127 ∧ (rows 1065).val=1079028274 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (157127:ℕ).primeCounting=(157131:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 157127 (by decide),←DirectIn15Rank14Grid50.ranks 157131 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 157127≤157131) flat 24690155519).symm.trans h.symm
  have small : (157131:ℕ).primeCounting=14445 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile110592 : (25193471999:ℕ).primeCounting=1100066935 := by
  have h:=sound 2152 (by decide)
  have coords : (rows 2152).x=25193471999 ∧ (rows 2152).p=158699 ∧ (rows 2152).val=1100052359 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (158699:ℕ).primeCounting=(158724:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 158699 (by decide),←DirectIn15Rank14Grid50.ranks 158724 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 158699≤158724) flat 25193471999).symm.trans h.symm
  have small : (158724:ℕ).primeCounting=14577 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom106496To110592
#print axioms FiroozCount.CensusAnchorFrom106496To110592.tile106496
#print axioms FiroozCount.CensusAnchorFrom106496To110592.tile110592
