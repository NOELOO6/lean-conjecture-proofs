import CensusAnchorFrom98304To102400Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom98304To102400
theorem tile98304 : (23683522559:ℕ).primeCounting=1036941837 := by
  have h:=sound 1034 (by decide)
  have coords : (rows 1034).x=23683522559 ∧ (rows 1034).p=153889 ∧ (rows 1034).val=1036927659 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (153889:ℕ).primeCounting=(153894:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 153889 (by decide),←DirectIn15Rank14Grid50.ranks 153894 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 153889≤153894) flat 23683522559).symm.trans h.symm
  have small : (153894:ℕ).primeCounting=14179 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile102400 : (24186839039:ℕ).primeCounting=1058002481 := by
  have h:=sound 2092 (by decide)
  have coords : (rows 2092).x=24186839039 ∧ (rows 2092).p=155521 ∧ (rows 2092).val=1057988166 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (155521:ℕ).primeCounting=(155521:ℕ).primeCounting := by
    rfl
  have hphi:= (phi_flat (by decide : 155521≤155521) flat 24186839039).symm.trans h.symm
  have small : (155521:ℕ).primeCounting=14316 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom98304To102400
#print axioms FiroozCount.CensusAnchorFrom98304To102400.tile98304
#print axioms FiroozCount.CensusAnchorFrom98304To102400.tile102400
