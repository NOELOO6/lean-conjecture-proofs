import CensusAnchorFrom274432To278528Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom274432To278528
theorem tile274432 : (45326131199:ℕ).primeCounting=1929562516 := by
  have h:=sound 2787 (by decide)
  have coords : (rows 2787).x=45326131199 ∧ (rows 2787).p=212897 ∧ (rows 2787).val=1929543479 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (212897:ℕ).primeCounting=(212899:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 212897 (by decide),←DirectIn15Rank14Grid50.ranks 212899 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 212897≤212899) flat 45326131199).symm.trans h.symm
  have small : (212899:ℕ).primeCounting=19038 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile278528 : (45829447679:ℕ).primeCounting=1950071367 := by
  have h:=sound 5644 (by decide)
  have coords : (rows 5644).x=45829447679 ∧ (rows 5644).p=214069 ∧ (rows 5644).val=1950052231 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (214069:ℕ).primeCounting=(214078:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 214069 (by decide),←DirectIn15Rank14Grid50.ranks 214078 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 214069≤214078) flat 45829447679).symm.trans h.symm
  have small : (214078:ℕ).primeCounting=19137 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom274432To278528
#print axioms FiroozCount.CensusAnchorFrom274432To278528.tile274432
#print axioms FiroozCount.CensusAnchorFrom274432To278528.tile278528
