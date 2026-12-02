import CensusAnchorFrom102400To106496Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom102400To106496
theorem tile102400 : (24186839039:ℕ).primeCounting=1058002481 := by
  have h:=sound 1057 (by decide)
  have coords : (rows 1057).x=24186839039 ∧ (rows 1057).p=155521 ∧ (rows 1057).val=1057988166 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (155521:ℕ).primeCounting=(155521:ℕ).primeCounting := by
    rfl
  have hphi:= (phi_flat (by decide : 155521≤155521) flat 24186839039).symm.trans h.symm
  have small : (155521:ℕ).primeCounting=14316 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile106496 : (24690155519:ℕ).primeCounting=1079042718 := by
  have h:=sound 2123 (by decide)
  have coords : (rows 2123).x=24690155519 ∧ (rows 2123).p=157127 ∧ (rows 2123).val=1079028274 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (157127:ℕ).primeCounting=(157131:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 157127 (by decide),←DirectIn15Rank14Grid50.ranks 157131 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 157127≤157131) flat 24690155519).symm.trans h.symm
  have small : (157131:ℕ).primeCounting=14445 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom102400To106496
#print axioms FiroozCount.CensusAnchorFrom102400To106496.tile102400
#print axioms FiroozCount.CensusAnchorFrom102400To106496.tile106496
