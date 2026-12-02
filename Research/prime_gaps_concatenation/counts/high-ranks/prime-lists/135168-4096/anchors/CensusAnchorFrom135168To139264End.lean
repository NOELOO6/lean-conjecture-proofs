import CensusAnchorFrom135168To139264Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom135168To139264
theorem tile135168 : (28213370879:ℕ).primeCounting=1225856640 := by
  have h:=sound 1228 (by decide)
  have coords : (rows 1228).x=28213370879 ∧ (rows 1228).p=167953 ∧ (rows 1228).val=1225841306 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (167953:ℕ).primeCounting=(167968:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 167953 (by decide),←DirectIn15Rank14Grid50.ranks 167968 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 167953≤167968) flat 28213370879).symm.trans h.symm
  have small : (167968:ℕ).primeCounting=15335 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile139264 : (28716687359:ℕ).primeCounting=1246764152 := by
  have h:=sound 2480 (by decide)
  have coords : (rows 2480).x=28716687359 ∧ (rows 2480).p=169457 ∧ (rows 2480).val=1246748704 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (169457:ℕ).primeCounting=(169459:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 169457 (by decide),←DirectIn15Rank14Grid50.ranks 169459 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 169457≤169459) flat 28716687359).symm.trans h.symm
  have small : (169459:ℕ).primeCounting=15449 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom135168To139264
#print axioms FiroozCount.CensusAnchorFrom135168To139264.tile135168
#print axioms FiroozCount.CensusAnchorFrom135168To139264.tile139264
