import CensusAnchorFrom73728To77824Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom73728To77824
theorem tile73728 : (20663623679:ℕ).primeCounting=910166351 := by
  have h:=sound 943 (by decide)
  have coords : (rows 943).x=20663623679 ∧ (rows 943).p=143743 ∧ (rows 943).val=910153028 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (143743:ℕ).primeCounting=(143748:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 143743 (by decide),←DirectIn15Rank14Grid50.ranks 143748 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 143743≤143748) flat 20663623679).symm.trans h.symm
  have small : (143748:ℕ).primeCounting=13324 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile77824 : (21166940159:ℕ).primeCounting=931348210 := by
  have h:=sound 1897 (by decide)
  have coords : (rows 1897).x=21166940159 ∧ (rows 1897).p=145487 ∧ (rows 1897).val=931334749 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (145487:ℕ).primeCounting=(145488:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 145487 (by decide),←DirectIn15Rank14Grid50.ranks 145488 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 145487≤145488) flat 21166940159).symm.trans h.symm
  have small : (145488:ℕ).primeCounting=13462 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom73728To77824
#print axioms FiroozCount.CensusAnchorFrom73728To77824.tile73728
#print axioms FiroozCount.CensusAnchorFrom73728To77824.tile77824
