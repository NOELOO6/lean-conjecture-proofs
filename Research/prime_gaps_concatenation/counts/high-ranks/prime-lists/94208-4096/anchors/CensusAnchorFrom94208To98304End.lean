import CensusAnchorFrom94208To98304Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom94208To98304
theorem tile94208 : (23180206079:ℕ).primeCounting=1015860226 := by
  have h:=sound 1005 (by decide)
  have coords : (rows 1005).x=23180206079 ∧ (rows 1005).p=152249 ∧ (rows 1005).val=1015846181 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (152249:ℕ).primeCounting=(152250:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 152249 (by decide),←DirectIn15Rank14Grid50.ranks 152250 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 152249≤152250) flat 23180206079).symm.trans h.symm
  have small : (152250:ℕ).primeCounting=14046 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile98304 : (23683522559:ℕ).primeCounting=1036941837 := by
  have h:=sound 2040 (by decide)
  have coords : (rows 2040).x=23683522559 ∧ (rows 2040).p=153889 ∧ (rows 2040).val=1036927659 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (153889:ℕ).primeCounting=(153894:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 153889 (by decide),←DirectIn15Rank14Grid50.ranks 153894 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 153889≤153894) flat 23683522559).symm.trans h.symm
  have small : (153894:ℕ).primeCounting=14179 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom94208To98304
#print axioms FiroozCount.CensusAnchorFrom94208To98304.tile94208
#print axioms FiroozCount.CensusAnchorFrom94208To98304.tile98304
