import CensusAnchorFrom262144To266240Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom262144To266240
theorem tile262144 : (43816181759:ℕ).primeCounting=1867981604 := by
  have h:=sound 2589 (by decide)
  have coords : (rows 2589).x=43816181759 ∧ (rows 2589).p=209317 ∧ (rows 2589).val=1867962860 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (209317:ℕ).primeCounting=(209323:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 209317 (by decide),←DirectIn15Rank14Grid50.ranks 209323 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 209317≤209323) flat 43816181759).symm.trans h.symm
  have small : (209323:ℕ).primeCounting=18745 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile266240 : (44319498239:ℕ).primeCounting=1888518244 := by
  have h:=sound 5222 (by decide)
  have coords : (rows 5222).x=44319498239 ∧ (rows 5222).p=210499 ∧ (rows 5222).val=1888499390 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (210499:ℕ).primeCounting=(210521:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 210499 (by decide),←DirectIn15Rank14Grid50.ranks 210521 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 210499≤210521) flat 44319498239).symm.trans h.symm
  have small : (210521:ℕ).primeCounting=18855 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom262144To266240
#print axioms FiroozCount.CensusAnchorFrom262144To266240.tile262144
#print axioms FiroozCount.CensusAnchorFrom262144To266240.tile266240
