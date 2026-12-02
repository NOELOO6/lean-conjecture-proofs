import CensusAnchorFrom217088To221184Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom217088To221184
theorem tile217088 : (38279700479:ℕ).primeCounting=1641426989 := by
  have h:=sound 2028 (by decide)
  have coords : (rows 2028).x=38279700479 ∧ (rows 2028).p=195599 ∧ (rows 2028).val=1641409365 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (195599:ℕ).primeCounting=(195651:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 195599 (by decide),←DirectIn15Rank14Grid50.ranks 195651 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 195599≤195651) flat 38279700479).symm.trans h.symm
  have small : (195651:ℕ).primeCounting=17625 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile221184 : (38783016959:ℕ).primeCounting=1662073780 := by
  have h:=sound 4122 (by decide)
  have coords : (rows 4122).x=38783016959 ∧ (rows 4122).p=196927 ∧ (rows 4122).val=1662056050 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (196927:ℕ).primeCounting=(196934:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 196927 (by decide),←DirectIn15Rank14Grid50.ranks 196934 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 196927≤196934) flat 38783016959).symm.trans h.symm
  have small : (196934:ℕ).primeCounting=17731 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom217088To221184
#print axioms FiroozCount.CensusAnchorFrom217088To221184.tile217088
#print axioms FiroozCount.CensusAnchorFrom217088To221184.tile221184
