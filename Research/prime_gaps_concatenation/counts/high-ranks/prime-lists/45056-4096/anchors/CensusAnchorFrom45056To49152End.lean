import CensusAnchorFrom45056To49152Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom45056To49152
theorem tile45056 : (17140408319:ℕ).primeCounting=761264306 := by
  have h:=sound 839 (by decide)
  have coords : (rows 839).x=17140408319 ∧ (rows 839).p=130873 ∧ (rows 839).val=761252069 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (130873:ℕ).primeCounting=(130921:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 130873 (by decide),←DirectIn15Rank14Grid50.ranks 130921 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 130873≤130921) flat 17140408319).symm.trans h.symm
  have small : (130921:ℕ).primeCounting=12238 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile49152 : (17643724799:ℕ).primeCounting=782608710 := by
  have h:=sound 1690 (by decide)
  have coords : (rows 1690).x=17643724799 ∧ (rows 1690).p=132817 ∧ (rows 1690).val=782596313 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (132817:ℕ).primeCounting=(132829:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 132817 (by decide),←DirectIn15Rank14Grid50.ranks 132829 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 132817≤132829) flat 17643724799).symm.trans h.symm
  have small : (132829:ℕ).primeCounting=12398 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom45056To49152
#print axioms FiroozCount.CensusAnchorFrom45056To49152.tile45056
#print axioms FiroozCount.CensusAnchorFrom45056To49152.tile49152
