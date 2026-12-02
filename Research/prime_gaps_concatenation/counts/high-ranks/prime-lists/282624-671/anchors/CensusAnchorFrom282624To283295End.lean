import CensusAnchorFrom282624To283295Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom282624To283295
theorem tile282624 : (46332764159:ℕ).primeCounting=1970566612 := by
  have h:=sound 2950 (by decide)
  have coords : (rows 2950).x=46332764159 ∧ (rows 2950).p=215249 ∧ (rows 2950).val=1970547385 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (215249:ℕ).primeCounting=(215250:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 215249 (by decide),←DirectIn15Rank14Grid50.ranks 215250 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 215249≤215250) flat 46332764159).symm.trans h.symm
  have small : (215250:ℕ).primeCounting=19228 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile283295 : (46415216639:ℕ).primeCounting=1973923502 := by
  have h:=sound 5905 (by decide)
  have coords : (rows 5905).x=46415216639 ∧ (rows 5905).p=215417 ∧ (rows 5905).val=1973904260 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (215417:ℕ).primeCounting=(215441:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 215417 (by decide),←DirectIn15Rank14Grid50.ranks 215441 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 215417≤215441) flat 46415216639).symm.trans h.symm
  have small : (215441:ℕ).primeCounting=19243 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom282624To283295
#print axioms FiroozCount.CensusAnchorFrom282624To283295.tile282624
#print axioms FiroozCount.CensusAnchorFrom282624To283295.tile283295
