import CensusAnchorFrom69632To73728Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom69632To73728
theorem tile69632 : (20160307199:ℕ).primeCounting=888963860 := by
  have h:=sound 922 (by decide)
  have coords : (rows 922).x=20160307199 ∧ (rows 922).p=141971 ∧ (rows 922).val=888950678 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (141971:ℕ).primeCounting=(141986:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 141971 (by decide),←DirectIn15Rank14Grid50.ranks 141986 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 141971≤141986) flat 20160307199).symm.trans h.symm
  have small : (141986:ℕ).primeCounting=13183 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile73728 : (20663623679:ℕ).primeCounting=910166351 := by
  have h:=sound 1866 (by decide)
  have coords : (rows 1866).x=20663623679 ∧ (rows 1866).p=143743 ∧ (rows 1866).val=910153028 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (143743:ℕ).primeCounting=(143748:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 143743 (by decide),←DirectIn15Rank14Grid50.ranks 143748 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 143743≤143748) flat 20663623679).symm.trans h.symm
  have small : (143748:ℕ).primeCounting=13324 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom69632To73728
#print axioms FiroozCount.CensusAnchorFrom69632To73728.tile69632
#print axioms FiroozCount.CensusAnchorFrom69632To73728.tile73728
