import CensusAnchorFrom225280To229376Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom225280To229376
theorem tile225280 : (39286333439:ℕ).primeCounting=1682709867 := by
  have h:=sound 2129 (by decide)
  have coords : (rows 2129).x=39286333439 ∧ (rows 2129).p=198197 ∧ (rows 2129).val=1682692031 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (198197:ℕ).primeCounting=(198207:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 198197 (by decide),←DirectIn15Rank14Grid50.ranks 198207 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 198197≤198207) flat 39286333439).symm.trans h.symm
  have small : (198207:ℕ).primeCounting=17837 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile229376 : (39789649919:ℕ).primeCounting=1703337333 := by
  have h:=sound 4290 (by decide)
  have coords : (rows 4290).x=39789649919 ∧ (rows 4290).p=199457 ∧ (rows 4290).val=1703319394 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (199457:ℕ).primeCounting=(199473:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 199457 (by decide),←DirectIn15Rank14Grid50.ranks 199473 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 199457≤199473) flat 39789649919).symm.trans h.symm
  have small : (199473:ℕ).primeCounting=17940 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom225280To229376
#print axioms FiroozCount.CensusAnchorFrom225280To229376.tile225280
#print axioms FiroozCount.CensusAnchorFrom225280To229376.tile229376
