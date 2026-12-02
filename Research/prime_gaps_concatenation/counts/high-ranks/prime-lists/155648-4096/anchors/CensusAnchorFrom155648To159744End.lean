import CensusAnchorFrom155648To159744Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom155648To159744
theorem tile155648 : (30729953279:ℕ).primeCounting=1330251179 := by
  have h:=sound 1392 (by decide)
  have coords : (rows 1392).x=30729953279 ∧ (rows 1392).p=175291 ∧ (rows 1392).val=1330235247 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (175291:ℕ).primeCounting=(175299:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 175291 (by decide),←DirectIn15Rank14Grid50.ranks 175299 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 175291≤175299) flat 30729953279).symm.trans h.symm
  have small : (175299:ℕ).primeCounting=15933 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile159744 : (31233269759:ℕ).primeCounting=1351084807 := by
  have h:=sound 2821 (by decide)
  have coords : (rows 2821).x=31233269759 ∧ (rows 2821).p=176713 ∧ (rows 2821).val=1351068746 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (176713:ℕ).primeCounting=(176729:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 176713 (by decide),←DirectIn15Rank14Grid50.ranks 176729 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 176713≤176729) flat 31233269759).symm.trans h.symm
  have small : (176729:ℕ).primeCounting=16062 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom155648To159744
#print axioms FiroozCount.CensusAnchorFrom155648To159744.tile155648
#print axioms FiroozCount.CensusAnchorFrom155648To159744.tile159744
