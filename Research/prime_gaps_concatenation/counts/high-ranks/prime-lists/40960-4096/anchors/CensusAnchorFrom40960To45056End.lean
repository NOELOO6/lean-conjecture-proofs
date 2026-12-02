import CensusAnchorFrom40960To45056Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom40960To45056
theorem tile40960 : (16637091839:ℕ).primeCounting=739891358 := by
  have h:=sound 825 (by decide)
  have coords : (rows 825).x=16637091839 ∧ (rows 825).p=128983 ∧ (rows 825).val=739879285 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (128983:ℕ).primeCounting=(128984:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 128983 (by decide),←DirectIn15Rank14Grid50.ranks 128984 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 128983≤128984) flat 16637091839).symm.trans h.symm
  have small : (128984:ℕ).primeCounting=12074 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile45056 : (17140408319:ℕ).primeCounting=761264306 := by
  have h:=sound 1665 (by decide)
  have coords : (rows 1665).x=17140408319 ∧ (rows 1665).p=130873 ∧ (rows 1665).val=761252069 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (130873:ℕ).primeCounting=(130921:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 130873 (by decide),←DirectIn15Rank14Grid50.ranks 130921 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 130873≤130921) flat 17140408319).symm.trans h.symm
  have small : (130921:ℕ).primeCounting=12238 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom40960To45056
#print axioms FiroozCount.CensusAnchorFrom40960To45056.tile40960
#print axioms FiroozCount.CensusAnchorFrom40960To45056.tile45056
