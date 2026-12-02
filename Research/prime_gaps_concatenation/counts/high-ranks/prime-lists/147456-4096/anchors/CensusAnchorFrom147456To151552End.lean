import CensusAnchorFrom147456To151552Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom147456To151552
theorem tile147456 : (29723320319:ℕ).primeCounting=1288534671 := by
  have h:=sound 1322 (by decide)
  have coords : (rows 1322).x=29723320319 ∧ (rows 1322).p=172399 ∧ (rows 1322).val=1288518971 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (172399:ℕ).primeCounting=(172404:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 172399 (by decide),←DirectIn15Rank14Grid50.ranks 172404 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 172399≤172404) flat 29723320319).symm.trans h.symm
  have small : (172404:ℕ).primeCounting=15701 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile151552 : (30226636799:ℕ).primeCounting=1309400356 := by
  have h:=sound 2674 (by decide)
  have coords : (rows 2674).x=30226636799 ∧ (rows 2674).p=173851 ∧ (rows 2674).val=1309384536 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (173851:ℕ).primeCounting=(173858:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 173851 (by decide),←DirectIn15Rank14Grid50.ranks 173858 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 173851≤173858) flat 30226636799).symm.trans h.symm
  have small : (173858:ℕ).primeCounting=15821 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom147456To151552
#print axioms FiroozCount.CensusAnchorFrom147456To151552.tile147456
#print axioms FiroozCount.CensusAnchorFrom147456To151552.tile151552
