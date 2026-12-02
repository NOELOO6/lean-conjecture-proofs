import CensusAnchorFrom159744To163840Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom159744To163840
theorem tile159744 : (31233269759:ℕ).primeCounting=1351084807 := by
  have h:=sound 1428 (by decide)
  have coords : (rows 1428).x=31233269759 ∧ (rows 1428).p=176713 ∧ (rows 1428).val=1351068746 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (176713:ℕ).primeCounting=(176729:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 176713 (by decide),←DirectIn15Rank14Grid50.ranks 176729 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 176713≤176729) flat 31233269759).symm.trans h.symm
  have small : (176729:ℕ).primeCounting=16062 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile163840 : (31736586239:ℕ).primeCounting=1371906527 := by
  have h:=sound 2882 (by decide)
  have coords : (rows 2882).x=31736586239 ∧ (rows 2882).p=178141 ∧ (rows 2882).val=1371890357 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (178141:ℕ).primeCounting=(178147:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 178141 (by decide),←DirectIn15Rank14Grid50.ranks 178147 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 178141≤178147) flat 31736586239).symm.trans h.symm
  have small : (178147:ℕ).primeCounting=16171 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom159744To163840
#print axioms FiroozCount.CensusAnchorFrom159744To163840.tile159744
#print axioms FiroozCount.CensusAnchorFrom159744To163840.tile163840
