import CensusAnchorFrom122880To126976Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom122880To126976
theorem tile122880 : (26703421439:ℕ).primeCounting=1163035551 := by
  have h:=sound 1159 (by decide)
  have coords : (rows 1159).x=26703421439 ∧ (rows 1159).p=163411 ∧ (rows 1159).val=1163020585 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (163411:ℕ).primeCounting=(163411:ℕ).primeCounting := by
    rfl
  have hphi:= (phi_flat (by decide : 163411≤163411) flat 26703421439).symm.trans h.symm
  have small : (163411:ℕ).primeCounting=14967 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile126976 : (27206737919:ℕ).primeCounting=1183991532 := by
  have h:=sound 2334 (by decide)
  have coords : (rows 2334).x=27206737919 ∧ (rows 2334).p=164911 ∧ (rows 2334).val=1183976444 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (164911:ℕ).primeCounting=(164944:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 164911 (by decide),←DirectIn15Rank14Grid50.ranks 164944 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 164911≤164944) flat 27206737919).symm.trans h.symm
  have small : (164944:ℕ).primeCounting=15089 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom122880To126976
#print axioms FiroozCount.CensusAnchorFrom122880To126976.tile122880
#print axioms FiroozCount.CensusAnchorFrom122880To126976.tile126976
