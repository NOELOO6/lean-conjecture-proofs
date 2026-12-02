import CensusAnchorFrom184320To188416Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom184320To188416
theorem tile184320 : (34253168639:ℕ).primeCounting=1475813141 := by
  have h:=sound 1638 (by decide)
  have coords : (rows 1638).x=34253168639 ∧ (rows 1638).p=185071 ∧ (rows 1638).val=1475796390 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (185071:ℕ).primeCounting=(185076:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 185071 (by decide),←DirectIn15Rank14Grid50.ranks 185076 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 185071≤185076) flat 34253168639).symm.trans h.symm
  have small : (185076:ℕ).primeCounting=16752 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile188416 : (34756485119:ℕ).primeCounting=1496557423 := by
  have h:=sound 3340 (by decide)
  have coords : (rows 3340).x=34756485119 ∧ (rows 3340).p=186419 ∧ (rows 3340).val=1496540550 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (186419:ℕ).primeCounting=(186430:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 186419 (by decide),←DirectIn15Rank14Grid50.ranks 186430 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 186419≤186430) flat 34756485119).symm.trans h.symm
  have small : (186430:ℕ).primeCounting=16874 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom184320To188416
#print axioms FiroozCount.CensusAnchorFrom184320To188416.tile184320
#print axioms FiroozCount.CensusAnchorFrom184320To188416.tile188416
