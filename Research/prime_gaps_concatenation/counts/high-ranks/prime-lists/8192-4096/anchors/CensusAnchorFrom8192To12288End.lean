import CensusAnchorFrom8192To12288Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom8192To12288
theorem tile8192 : (12610559999:ℕ).primeCounting=567836508 := by
  have h:=sound 717 (by decide)
  have coords : (rows 717).x=12610559999 ∧ (rows 717).p=112291 ∧ (rows 717).val=567825861 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (112291:ℕ).primeCounting=(112296:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 112291 (by decide),←DirectIn15Rank14Grid50.ranks 112296 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 112291≤112296) flat 12610559999).symm.trans h.symm
  have small : (112296:ℕ).primeCounting=10648 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile12288 : (13113876479:ℕ).primeCounting=589458154 := by
  have h:=sound 1448 (by decide)
  have coords : (rows 1448).x=13113876479 ∧ (rows 1448).p=114493 ∧ (rows 1448).val=589447325 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (114493:ℕ).primeCounting=(114515:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 114493 (by decide),←DirectIn15Rank14Grid50.ranks 114515 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 114493≤114515) flat 13113876479).symm.trans h.symm
  have small : (114515:ℕ).primeCounting=10830 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom8192To12288
#print axioms FiroozCount.CensusAnchorFrom8192To12288.tile8192
#print axioms FiroozCount.CensusAnchorFrom8192To12288.tile12288
