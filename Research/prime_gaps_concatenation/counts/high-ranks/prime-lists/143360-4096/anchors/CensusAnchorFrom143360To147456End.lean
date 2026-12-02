import CensusAnchorFrom143360To147456Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom143360To147456
theorem tile143360 : (29220003839:ℕ).primeCounting=1267657562 := by
  have h:=sound 1278 (by decide)
  have coords : (rows 1278).x=29220003839 ∧ (rows 1278).p=170927 ∧ (rows 1278).val=1267641982 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (170927:ℕ).primeCounting=(170938:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 170927 (by decide),←DirectIn15Rank14Grid50.ranks 170938 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 170927≤170938) flat 29220003839).symm.trans h.symm
  have small : (170938:ℕ).primeCounting=15581 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile147456 : (29723320319:ℕ).primeCounting=1288534671 := by
  have h:=sound 2601 (by decide)
  have coords : (rows 2601).x=29723320319 ∧ (rows 2601).p=172399 ∧ (rows 2601).val=1288518971 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (172399:ℕ).primeCounting=(172404:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 172399 (by decide),←DirectIn15Rank14Grid50.ranks 172404 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 172399≤172404) flat 29723320319).symm.trans h.symm
  have small : (172404:ℕ).primeCounting=15701 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom143360To147456
#print axioms FiroozCount.CensusAnchorFrom143360To147456.tile143360
#print axioms FiroozCount.CensusAnchorFrom143360To147456.tile147456
