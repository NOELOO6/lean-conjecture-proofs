import CensusAnchorFrom57344To61440Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom57344To61440
theorem tile57344 : (18650357759:ℕ).primeCounting=825222430 := by
  have h:=sound 880 (by decide)
  have coords : (rows 880).x=18650357759 ∧ (rows 880).p=136559 ∧ (rows 880).val=825209709 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (136559:ℕ).primeCounting=(136566:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 136559 (by decide),←DirectIn15Rank14Grid50.ranks 136566 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 136559≤136566) flat 18650357759).symm.trans h.symm
  have small : (136566:ℕ).primeCounting=12722 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile61440 : (19153674239:ℕ).primeCounting=846493163 := by
  have h:=sound 1771 (by decide)
  have coords : (rows 1771).x=19153674239 ∧ (rows 1771).p=138389 ∧ (rows 1771).val=846480290 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (138389:ℕ).primeCounting=(138396:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 138389 (by decide),←DirectIn15Rank14Grid50.ranks 138396 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 138389≤138396) flat 19153674239).symm.trans h.symm
  have small : (138396:ℕ).primeCounting=12874 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom57344To61440
#print axioms FiroozCount.CensusAnchorFrom57344To61440.tile57344
#print axioms FiroozCount.CensusAnchorFrom57344To61440.tile61440
