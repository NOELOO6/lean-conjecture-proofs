import CensusAnchorFrom126976To131072Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom126976To131072
theorem tile126976 : (27206737919:ℕ).primeCounting=1183991532 := by
  have h:=sound 1174 (by decide)
  have coords : (rows 1174).x=27206737919 ∧ (rows 1174).p=164911 ∧ (rows 1174).val=1183976444 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (164911:ℕ).primeCounting=(164944:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 164911 (by decide),←DirectIn15Rank14Grid50.ranks 164944 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 164911≤164944) flat 27206737919).symm.trans h.symm
  have small : (164944:ℕ).primeCounting=15089 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile131072 : (27710054399:ℕ).primeCounting=1204933133 := by
  have h:=sound 2382 (by decide)
  have coords : (rows 2382).x=27710054399 ∧ (rows 2382).p=166457 ∧ (rows 2382).val=1204917925 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (166457:ℕ).primeCounting=(166463:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 166457 (by decide),←DirectIn15Rank14Grid50.ranks 166463 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 166457≤166463) flat 27710054399).symm.trans h.symm
  have small : (166463:ℕ).primeCounting=15209 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom126976To131072
#print axioms FiroozCount.CensusAnchorFrom126976To131072.tile126976
#print axioms FiroozCount.CensusAnchorFrom126976To131072.tile131072
