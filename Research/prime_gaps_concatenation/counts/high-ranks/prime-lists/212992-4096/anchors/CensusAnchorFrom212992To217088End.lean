import CensusAnchorFrom212992To217088Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom212992To217088
theorem tile212992 : (37776383999:ℕ).primeCounting=1620764716 := by
  have h:=sound 1964 (by decide)
  have coords : (rows 1964).x=37776383999 ∧ (rows 1964).p=194353 ∧ (rows 1964).val=1620747193 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (194353:ℕ).primeCounting=(194361:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 194353 (by decide),←DirectIn15Rank14Grid50.ranks 194361 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 194353≤194361) flat 37776383999).symm.trans h.symm
  have small : (194361:ℕ).primeCounting=17524 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile217088 : (38279700479:ℕ).primeCounting=1641426989 := by
  have h:=sound 3993 (by decide)
  have coords : (rows 3993).x=38279700479 ∧ (rows 3993).p=195599 ∧ (rows 3993).val=1641409365 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (195599:ℕ).primeCounting=(195651:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 195599 (by decide),←DirectIn15Rank14Grid50.ranks 195651 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 195599≤195651) flat 38279700479).symm.trans h.symm
  have small : (195651:ℕ).primeCounting=17625 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom212992To217088
#print axioms FiroozCount.CensusAnchorFrom212992To217088.tile212992
#print axioms FiroozCount.CensusAnchorFrom212992To217088.tile217088
