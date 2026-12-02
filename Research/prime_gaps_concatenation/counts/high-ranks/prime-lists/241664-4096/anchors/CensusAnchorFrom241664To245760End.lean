import CensusAnchorFrom241664To245760Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom241664To245760
theorem tile241664 : (41299599359:ℕ).primeCounting=1765153476 := by
  have h:=sound 2314 (by decide)
  have coords : (rows 2314).x=41299599359 ∧ (rows 2314).p=203221 ∧ (rows 2314).val=1765135237 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (203221:ℕ).primeCounting=(203223:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 203221 (by decide),←DirectIn15Rank14Grid50.ranks 203223 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 203221≤203223) flat 41299599359).symm.trans h.symm
  have small : (203223:ℕ).primeCounting=18240 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile245760 : (41802915839:ℕ).primeCounting=1785740913 := by
  have h:=sound 4705 (by decide)
  have coords : (rows 4705).x=41802915839 ∧ (rows 4705).p=204443 ∧ (rows 4705).val=1785722574 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (204443:ℕ).primeCounting=(204457:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 204443 (by decide),←DirectIn15Rank14Grid50.ranks 204457 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 204443≤204457) flat 41802915839).symm.trans h.symm
  have small : (204457:ℕ).primeCounting=18340 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom241664To245760
#print axioms FiroozCount.CensusAnchorFrom241664To245760.tile241664
#print axioms FiroozCount.CensusAnchorFrom241664To245760.tile245760
