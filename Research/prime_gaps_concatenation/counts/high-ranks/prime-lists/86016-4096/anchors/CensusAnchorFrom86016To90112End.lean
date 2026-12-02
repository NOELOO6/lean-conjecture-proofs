import CensusAnchorFrom86016To90112Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom86016To90112
theorem tile86016 : (22173573119:ℕ).primeCounting=973646074 := by
  have h:=sound 977 (by decide)
  have coords : (rows 977).x=22173573119 ∧ (rows 977).p=148891 ∧ (rows 977).val=973632328 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (148891:ℕ).primeCounting=(148907:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 148891 (by decide),←DirectIn15Rank14Grid50.ranks 148907 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 148891≤148907) flat 22173573119).symm.trans h.symm
  have small : (148907:ℕ).primeCounting=13747 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile90112 : (22676889599:ℕ).primeCounting=994764226 := by
  have h:=sound 1977 (by decide)
  have coords : (rows 1977).x=22676889599 ∧ (rows 1977).p=150587 ∧ (rows 1977).val=994750327 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (150587:ℕ).primeCounting=(150588:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 150587 (by decide),←DirectIn15Rank14Grid50.ranks 150588 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 150587≤150588) flat 22676889599).symm.trans h.symm
  have small : (150588:ℕ).primeCounting=13900 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom86016To90112
#print axioms FiroozCount.CensusAnchorFrom86016To90112.tile86016
#print axioms FiroozCount.CensusAnchorFrom86016To90112.tile90112
