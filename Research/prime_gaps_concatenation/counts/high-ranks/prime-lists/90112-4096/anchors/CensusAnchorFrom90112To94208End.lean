import CensusAnchorFrom90112To94208Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom90112To94208
theorem tile90112 : (22676889599:ℕ).primeCounting=994764226 := by
  have h:=sound 999 (by decide)
  have coords : (rows 999).x=22676889599 ∧ (rows 999).p=150587 ∧ (rows 999).val=994750327 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (150587:ℕ).primeCounting=(150588:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 150587 (by decide),←DirectIn15Rank14Grid50.ranks 150588 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 150587≤150588) flat 22676889599).symm.trans h.symm
  have small : (150588:ℕ).primeCounting=13900 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile94208 : (23180206079:ℕ).primeCounting=1015860226 := by
  have h:=sound 2005 (by decide)
  have coords : (rows 2005).x=23180206079 ∧ (rows 2005).p=152249 ∧ (rows 2005).val=1015846181 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (152249:ℕ).primeCounting=(152250:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 152249 (by decide),←DirectIn15Rank14Grid50.ranks 152250 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 152249≤152250) flat 23180206079).symm.trans h.symm
  have small : (152250:ℕ).primeCounting=14046 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom90112To94208
#print axioms FiroozCount.CensusAnchorFrom90112To94208.tile90112
#print axioms FiroozCount.CensusAnchorFrom90112To94208.tile94208
