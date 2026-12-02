import CensusAnchorFrom278528To282624Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom278528To282624
theorem tile278528 : (45829447679:ℕ).primeCounting=1950071367 := by
  have h:=sound 2856 (by decide)
  have coords : (rows 2856).x=45829447679 ∧ (rows 2856).p=214069 ∧ (rows 2856).val=1950052231 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (214069:ℕ).primeCounting=(214078:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 214069 (by decide),←DirectIn15Rank14Grid50.ranks 214078 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 214069≤214078) flat 45829447679).symm.trans h.symm
  have small : (214078:ℕ).primeCounting=19137 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile282624 : (46332764159:ℕ).primeCounting=1970566612 := by
  have h:=sound 5807 (by decide)
  have coords : (rows 5807).x=46332764159 ∧ (rows 5807).p=215249 ∧ (rows 5807).val=1970547385 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (215249:ℕ).primeCounting=(215250:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 215249 (by decide),←DirectIn15Rank14Grid50.ranks 215250 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 215249≤215250) flat 46332764159).symm.trans h.symm
  have small : (215250:ℕ).primeCounting=19228 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom278528To282624
#print axioms FiroozCount.CensusAnchorFrom278528To282624.tile278528
#print axioms FiroozCount.CensusAnchorFrom278528To282624.tile282624
