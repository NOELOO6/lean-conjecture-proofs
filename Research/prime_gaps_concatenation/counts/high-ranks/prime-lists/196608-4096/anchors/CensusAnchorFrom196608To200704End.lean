import CensusAnchorFrom196608To200704Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom196608To200704
theorem tile196608 : (35763118079:ℕ).primeCounting=1538009255 := by
  have h:=sound 1785 (by decide)
  have coords : (rows 1785).x=35763118079 ∧ (rows 1785).p=189067 ∧ (rows 1785).val=1537992167 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (189067:ℕ).primeCounting=(189111:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 189067 (by decide),←DirectIn15Rank14Grid50.ranks 189111 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 189067≤189111) flat 35763118079).symm.trans h.symm
  have small : (189111:ℕ).primeCounting=17089 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile200704 : (36266434559:ℕ).primeCounting=1558717689 := by
  have h:=sound 3615 (by decide)
  have coords : (rows 3615).x=36266434559 ∧ (rows 3615).p=190409 ∧ (rows 3615).val=1558700490 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (190409:ℕ).primeCounting=(190437:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 190409 (by decide),←DirectIn15Rank14Grid50.ranks 190437 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 190409≤190437) flat 36266434559).symm.trans h.symm
  have small : (190437:ℕ).primeCounting=17200 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom196608To200704
#print axioms FiroozCount.CensusAnchorFrom196608To200704.tile196608
#print axioms FiroozCount.CensusAnchorFrom196608To200704.tile200704
