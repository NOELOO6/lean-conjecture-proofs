import CensusAnchorFrom139264To143360Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom139264To143360
theorem tile139264 : (28716687359:ℕ).primeCounting=1246764152 := by
  have h:=sound 1251 (by decide)
  have coords : (rows 1251).x=28716687359 ∧ (rows 1251).p=169457 ∧ (rows 1251).val=1246748704 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (169457:ℕ).primeCounting=(169459:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 169457 (by decide),←DirectIn15Rank14Grid50.ranks 169459 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 169457≤169459) flat 28716687359).symm.trans h.symm
  have small : (169459:ℕ).primeCounting=15449 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile143360 : (29220003839:ℕ).primeCounting=1267657562 := by
  have h:=sound 2530 (by decide)
  have coords : (rows 2530).x=29220003839 ∧ (rows 2530).p=170927 ∧ (rows 2530).val=1267641982 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (170927:ℕ).primeCounting=(170938:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 170927 (by decide),←DirectIn15Rank14Grid50.ranks 170938 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 170927≤170938) flat 29220003839).symm.trans h.symm
  have small : (170938:ℕ).primeCounting=15581 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom139264To143360
#print axioms FiroozCount.CensusAnchorFrom139264To143360.tile139264
#print axioms FiroozCount.CensusAnchorFrom139264To143360.tile143360
