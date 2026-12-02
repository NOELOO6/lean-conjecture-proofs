import CensusAnchorFrom208896To212992Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom208896To212992
theorem tile208896 : (37273067519:ℕ).primeCounting=1600093325 := by
  have h:=sound 1920 (by decide)
  have coords : (rows 1920).x=37273067519 ∧ (rows 1920).p=193057 ∧ (rows 1920).val=1600075904 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (193057:ℕ).primeCounting=(193062:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 193057 (by decide),←DirectIn15Rank14Grid50.ranks 193062 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 193057≤193062) flat 37273067519).symm.trans h.symm
  have small : (193062:ℕ).primeCounting=17422 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile212992 : (37776383999:ℕ).primeCounting=1620764716 := by
  have h:=sound 3885 (by decide)
  have coords : (rows 3885).x=37776383999 ∧ (rows 3885).p=194353 ∧ (rows 3885).val=1620747193 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (194353:ℕ).primeCounting=(194361:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 194353 (by decide),←DirectIn15Rank14Grid50.ranks 194361 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 194353≤194361) flat 37776383999).symm.trans h.symm
  have small : (194361:ℕ).primeCounting=17524 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom208896To212992
#print axioms FiroozCount.CensusAnchorFrom208896To212992.tile208896
#print axioms FiroozCount.CensusAnchorFrom208896To212992.tile212992
