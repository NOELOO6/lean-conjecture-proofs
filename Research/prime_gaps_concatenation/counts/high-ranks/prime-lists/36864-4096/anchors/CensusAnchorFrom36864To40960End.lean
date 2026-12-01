import CensusAnchorFrom36864To40960Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom36864To40960
theorem tile36864 : (16133775359:ℕ).primeCounting=718492777 := by
  have h:=sound 810 (by decide)
  have coords : (rows 810).x=16133775359 ∧ (rows 810).p=126989 ∧ (rows 810).val=718480877 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (126989:ℕ).primeCounting=(127018:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 126989 (by decide),←DirectIn15Rank14Grid50.ranks 127018 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 126989≤127018) flat 16133775359).symm.trans h.symm
  have small : (127018:ℕ).primeCounting=11901 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile40960 : (16637091839:ℕ).primeCounting=739891358 := by
  have h:=sound 1636 (by decide)
  have coords : (rows 1636).x=16637091839 ∧ (rows 1636).p=128983 ∧ (rows 1636).val=739879285 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (128983:ℕ).primeCounting=(128984:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 128983 (by decide),←DirectIn15Rank14Grid50.ranks 128984 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 128983≤128984) flat 16637091839).symm.trans h.symm
  have small : (128984:ℕ).primeCounting=12074 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom36864To40960
#print axioms FiroozCount.CensusAnchorFrom36864To40960.tile36864
#print axioms FiroozCount.CensusAnchorFrom36864To40960.tile40960
