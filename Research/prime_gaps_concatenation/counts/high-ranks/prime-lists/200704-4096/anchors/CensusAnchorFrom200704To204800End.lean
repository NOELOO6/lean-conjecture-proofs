import CensusAnchorFrom200704To204800Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom200704To204800
theorem tile200704 : (36266434559:ℕ).primeCounting=1558717689 := by
  have h:=sound 1829 (by decide)
  have coords : (rows 1829).x=36266434559 ∧ (rows 1829).p=190409 ∧ (rows 1829).val=1558700490 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (190409:ℕ).primeCounting=(190437:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 190409 (by decide),←DirectIn15Rank14Grid50.ranks 190437 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 190409≤190437) flat 36266434559).symm.trans h.symm
  have small : (190437:ℕ).primeCounting=17200 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile204800 : (36769751039:ℕ).primeCounting=1579410911 := by
  have h:=sound 3715 (by decide)
  have coords : (rows 3715).x=36769751039 ∧ (rows 3715).p=191749 ∧ (rows 3715).val=1579393604 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (191749:ℕ).primeCounting=(191754:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 191749 (by decide),←DirectIn15Rank14Grid50.ranks 191754 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 191749≤191754) flat 36769751039).symm.trans h.symm
  have small : (191754:ℕ).primeCounting=17308 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom200704To204800
#print axioms FiroozCount.CensusAnchorFrom200704To204800.tile200704
#print axioms FiroozCount.CensusAnchorFrom200704To204800.tile204800
