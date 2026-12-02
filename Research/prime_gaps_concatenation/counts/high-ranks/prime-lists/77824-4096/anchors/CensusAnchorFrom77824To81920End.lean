import CensusAnchorFrom77824To81920Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom77824To81920
theorem tile77824 : (21166940159:ℕ).primeCounting=931348210 := by
  have h:=sound 953 (by decide)
  have coords : (rows 953).x=21166940159 ∧ (rows 953).p=145487 ∧ (rows 953).val=931334749 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (145487:ℕ).primeCounting=(145488:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 145487 (by decide),←DirectIn15Rank14Grid50.ranks 145488 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 145487≤145488) flat 21166940159).symm.trans h.symm
  have small : (145488:ℕ).primeCounting=13462 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile81920 : (21670256639:ℕ).primeCounting=952508335 := by
  have h:=sound 1914 (by decide)
  have coords : (rows 1914).x=21670256639 ∧ (rows 1914).p=147197 ∧ (rows 1914).val=952494730 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (147197:ℕ).primeCounting=(147208:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 147197 (by decide),←DirectIn15Rank14Grid50.ranks 147208 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 147197≤147208) flat 21670256639).symm.trans h.symm
  have small : (147208:ℕ).primeCounting=13606 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom77824To81920
#print axioms FiroozCount.CensusAnchorFrom77824To81920.tile77824
#print axioms FiroozCount.CensusAnchorFrom77824To81920.tile81920
