import CensusAnchorFrom12288To16384Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom12288To16384
theorem tile12288 : (13113876479:ℕ).primeCounting=589458154 := by
  have h:=sound 730 (by decide)
  have coords : (rows 730).x=13113876479 ∧ (rows 730).p=114493 ∧ (rows 730).val=589447325 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (114493:ℕ).primeCounting=(114515:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 114493 (by decide),←DirectIn15Rank14Grid50.ranks 114515 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 114493≤114515) flat 13113876479).symm.trans h.symm
  have small : (114515:ℕ).primeCounting=10830 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile16384 : (13617192959:ℕ).primeCounting=611045559 := by
  have h:=sound 1476 (by decide)
  have coords : (rows 1476).x=13617192959 ∧ (rows 1476).p=116689 ∧ (rows 1476).val=611034542 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (116689:ℕ).primeCounting=(116692:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 116689 (by decide),←DirectIn15Rank14Grid50.ranks 116692 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 116689≤116692) flat 13617192959).symm.trans h.symm
  have small : (116692:ℕ).primeCounting=11018 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom12288To16384
#print axioms FiroozCount.CensusAnchorFrom12288To16384.tile12288
#print axioms FiroozCount.CensusAnchorFrom12288To16384.tile16384
