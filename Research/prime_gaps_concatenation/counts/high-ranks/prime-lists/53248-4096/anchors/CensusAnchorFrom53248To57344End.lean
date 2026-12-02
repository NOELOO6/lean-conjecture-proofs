import CensusAnchorFrom53248To57344Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom53248To57344
theorem tile53248 : (18147041279:ℕ).primeCounting=803927634 := by
  have h:=sound 861 (by decide)
  have coords : (rows 861).x=18147041279 ∧ (rows 861).p=134707 ∧ (rows 861).val=803915080 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (134707:ℕ).primeCounting=(134710:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 134707 (by decide),←DirectIn15Rank14Grid50.ranks 134710 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 134707≤134710) flat 18147041279).symm.trans h.symm
  have small : (134710:ℕ).primeCounting=12555 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile57344 : (18650357759:ℕ).primeCounting=825222430 := by
  have h:=sound 1742 (by decide)
  have coords : (rows 1742).x=18650357759 ∧ (rows 1742).p=136559 ∧ (rows 1742).val=825209709 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (136559:ℕ).primeCounting=(136566:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 136559 (by decide),←DirectIn15Rank14Grid50.ranks 136566 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 136559≤136566) flat 18650357759).symm.trans h.symm
  have small : (136566:ℕ).primeCounting=12722 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom53248To57344
#print axioms FiroozCount.CensusAnchorFrom53248To57344.tile53248
#print axioms FiroozCount.CensusAnchorFrom53248To57344.tile57344
