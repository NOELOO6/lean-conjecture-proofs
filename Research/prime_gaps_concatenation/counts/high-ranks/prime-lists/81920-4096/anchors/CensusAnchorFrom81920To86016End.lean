import CensusAnchorFrom81920To86016Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom81920To86016
theorem tile81920 : (21670256639:ℕ).primeCounting=952508335 := by
  have h:=sound 960 (by decide)
  have coords : (rows 960).x=21670256639 ∧ (rows 960).p=147197 ∧ (rows 960).val=952494730 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (147197:ℕ).primeCounting=(147208:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 147197 (by decide),←DirectIn15Rank14Grid50.ranks 147208 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 147197≤147208) flat 21670256639).symm.trans h.symm
  have small : (147208:ℕ).primeCounting=13606 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile86016 : (22173573119:ℕ).primeCounting=973646074 := by
  have h:=sound 1938 (by decide)
  have coords : (rows 1938).x=22173573119 ∧ (rows 1938).p=148891 ∧ (rows 1938).val=973632328 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (148891:ℕ).primeCounting=(148907:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 148891 (by decide),←DirectIn15Rank14Grid50.ranks 148907 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 148891≤148907) flat 22173573119).symm.trans h.symm
  have small : (148907:ℕ).primeCounting=13747 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom81920To86016
#print axioms FiroozCount.CensusAnchorFrom81920To86016.tile81920
#print axioms FiroozCount.CensusAnchorFrom81920To86016.tile86016
