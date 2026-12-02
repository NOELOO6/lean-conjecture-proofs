import CensusAnchorFrom237568To241664Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom237568To241664
theorem tile237568 : (40796282879:ℕ).primeCounting=1744561828 := by
  have h:=sound 2269 (by decide)
  have coords : (rows 2269).x=40796282879 ∧ (rows 2269).p=201979 ∧ (rows 2269).val=1744543682 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (201979:ℕ).primeCounting=(201980:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 201979 (by decide),←DirectIn15Rank14Grid50.ranks 201980 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 201979≤201980) flat 40796282879).symm.trans h.symm
  have small : (201980:ℕ).primeCounting=18147 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile241664 : (41299599359:ℕ).primeCounting=1765153476 := by
  have h:=sound 4584 (by decide)
  have coords : (rows 4584).x=41299599359 ∧ (rows 4584).p=203221 ∧ (rows 4584).val=1765135237 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (203221:ℕ).primeCounting=(203223:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 203221 (by decide),←DirectIn15Rank14Grid50.ranks 203223 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 203221≤203223) flat 41299599359).symm.trans h.symm
  have small : (203223:ℕ).primeCounting=18240 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom237568To241664
#print axioms FiroozCount.CensusAnchorFrom237568To241664.tile237568
#print axioms FiroozCount.CensusAnchorFrom237568To241664.tile241664
