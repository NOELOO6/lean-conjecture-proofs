import CensusAnchorFrom188416To192512Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom188416To192512
theorem tile188416 : (34756485119:ℕ).primeCounting=1496557423 := by
  have h:=sound 1701 (by decide)
  have coords : (rows 1701).x=34756485119 ∧ (rows 1701).p=186419 ∧ (rows 1701).val=1496540550 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (186419:ℕ).primeCounting=(186430:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 186419 (by decide),←DirectIn15Rank14Grid50.ranks 186430 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 186419≤186430) flat 34756485119).symm.trans h.symm
  have small : (186430:ℕ).primeCounting=16874 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile192512 : (35259801599:ℕ).primeCounting=1517288072 := by
  have h:=sound 3447 (by decide)
  have coords : (rows 3447).x=35259801599 ∧ (rows 3447).p=187763 ∧ (rows 3447).val=1517271089 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (187763:ℕ).primeCounting=(187775:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 187763 (by decide),←DirectIn15Rank14Grid50.ranks 187775 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 187763≤187775) flat 35259801599).symm.trans h.symm
  have small : (187775:ℕ).primeCounting=16984 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom188416To192512
#print axioms FiroozCount.CensusAnchorFrom188416To192512.tile188416
#print axioms FiroozCount.CensusAnchorFrom188416To192512.tile192512
