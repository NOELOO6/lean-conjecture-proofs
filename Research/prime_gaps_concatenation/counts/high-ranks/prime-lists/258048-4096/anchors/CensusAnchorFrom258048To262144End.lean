import CensusAnchorFrom258048To262144Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom258048To262144
theorem tile258048 : (43312865279:ℕ).primeCounting=1847434448 := by
  have h:=sound 2556 (by decide)
  have coords : (rows 2556).x=43312865279 ∧ (rows 2556).p=208111 ∧ (rows 2556).val=1847415805 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (208111:ℕ).primeCounting=(208117:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 208111 (by decide),←DirectIn15Rank14Grid50.ranks 208117 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 208111≤208117) flat 43312865279).symm.trans h.symm
  have small : (208117:ℕ).primeCounting=18644 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile262144 : (43816181759:ℕ).primeCounting=1867981604 := by
  have h:=sound 5146 (by decide)
  have coords : (rows 5146).x=43816181759 ∧ (rows 5146).p=209317 ∧ (rows 5146).val=1867962860 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (209317:ℕ).primeCounting=(209323:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 209317 (by decide),←DirectIn15Rank14Grid50.ranks 209323 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 209317≤209323) flat 43816181759).symm.trans h.symm
  have small : (209323:ℕ).primeCounting=18745 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom258048To262144
#print axioms FiroozCount.CensusAnchorFrom258048To262144.tile258048
#print axioms FiroozCount.CensusAnchorFrom258048To262144.tile262144
