import CensusAnchorFrom163840To167936Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom163840To167936
theorem tile163840 : (31736586239:ℕ).primeCounting=1371906527 := by
  have h:=sound 1453 (by decide)
  have coords : (rows 1453).x=31736586239 ∧ (rows 1453).p=178141 ∧ (rows 1453).val=1371890357 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (178141:ℕ).primeCounting=(178147:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 178141 (by decide),←DirectIn15Rank14Grid50.ranks 178147 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 178141≤178147) flat 31736586239).symm.trans h.symm
  have small : (178147:ℕ).primeCounting=16171 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile167936 : (32239902719:ℕ).primeCounting=1392715326 := by
  have h:=sound 2950 (by decide)
  have coords : (rows 2950).x=32239902719 ∧ (rows 2950).p=179549 ∧ (rows 2950).val=1392699030 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (179549:ℕ).primeCounting=(179554:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 179549 (by decide),←DirectIn15Rank14Grid50.ranks 179554 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 179549≤179554) flat 32239902719).symm.trans h.symm
  have small : (179554:ℕ).primeCounting=16297 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom163840To167936
#print axioms FiroozCount.CensusAnchorFrom163840To167936.tile163840
#print axioms FiroozCount.CensusAnchorFrom163840To167936.tile167936
