import CensusAnchorFrom49152To53248Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom49152To53248
theorem tile49152 : (17643724799:ℕ).primeCounting=782608710 := by
  have h:=sound 850 (by decide)
  have coords : (rows 850).x=17643724799 ∧ (rows 850).p=132817 ∧ (rows 850).val=782596313 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (132817:ℕ).primeCounting=(132829:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 132817 (by decide),←DirectIn15Rank14Grid50.ranks 132829 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 132817≤132829) flat 17643724799).symm.trans h.symm
  have small : (132829:ℕ).primeCounting=12398 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile53248 : (18147041279:ℕ).primeCounting=803927634 := by
  have h:=sound 1712 (by decide)
  have coords : (rows 1712).x=18147041279 ∧ (rows 1712).p=134707 ∧ (rows 1712).val=803915080 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (134707:ℕ).primeCounting=(134710:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 134707 (by decide),←DirectIn15Rank14Grid50.ranks 134710 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 134707≤134710) flat 18147041279).symm.trans h.symm
  have small : (134710:ℕ).primeCounting=12555 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom49152To53248
#print axioms FiroozCount.CensusAnchorFrom49152To53248.tile49152
#print axioms FiroozCount.CensusAnchorFrom49152To53248.tile53248
