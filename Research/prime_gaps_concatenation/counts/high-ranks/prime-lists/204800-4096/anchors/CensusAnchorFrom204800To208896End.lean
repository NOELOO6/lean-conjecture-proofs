import CensusAnchorFrom204800To208896Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom204800To208896
theorem tile204800 : (36769751039:ℕ).primeCounting=1579410911 := by
  have h:=sound 1885 (by decide)
  have coords : (rows 1885).x=36769751039 ∧ (rows 1885).p=191749 ∧ (rows 1885).val=1579393604 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (191749:ℕ).primeCounting=(191754:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 191749 (by decide),←DirectIn15Rank14Grid50.ranks 191754 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 191749≤191754) flat 36769751039).symm.trans h.symm
  have small : (191754:ℕ).primeCounting=17308 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile208896 : (37273067519:ℕ).primeCounting=1600093325 := by
  have h:=sound 3806 (by decide)
  have coords : (rows 3806).x=37273067519 ∧ (rows 3806).p=193057 ∧ (rows 3806).val=1600075904 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (193057:ℕ).primeCounting=(193062:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 193057 (by decide),←DirectIn15Rank14Grid50.ranks 193062 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 193057≤193062) flat 37273067519).symm.trans h.symm
  have small : (193062:ℕ).primeCounting=17422 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom204800To208896
#print axioms FiroozCount.CensusAnchorFrom204800To208896.tile204800
#print axioms FiroozCount.CensusAnchorFrom204800To208896.tile208896
