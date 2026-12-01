import CensusAnchorFrom20480To24576Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom20480To24576
theorem tile20480 : (14120509439:ℕ).primeCounting=632595889 := by
  have h:=sound 756 (by decide)
  have coords : (rows 756).x=14120509439 ∧ (rows 756).p=118819 ∧ (rows 756).val=632584690 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (118819:ℕ).primeCounting=(118829:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 118819 (by decide),←DirectIn15Rank14Grid50.ranks 118829 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 118819≤118829) flat 14120509439).symm.trans h.symm
  have small : (118829:ℕ).primeCounting=11200 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile24576 : (14623825919:ℕ).primeCounting=654117226 := by
  have h:=sound 1533 (by decide)
  have coords : (rows 1533).x=14623825919 ∧ (rows 1533).p=120929 ∧ (rows 1533).val=654105844 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (120929:ℕ).primeCounting=(120929:ℕ).primeCounting := by
    rfl
  have hphi:= (phi_flat (by decide : 120929≤120929) flat 14623825919).symm.trans h.symm
  have small : (120929:ℕ).primeCounting=11383 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom20480To24576
#print axioms FiroozCount.CensusAnchorFrom20480To24576.tile20480
#print axioms FiroozCount.CensusAnchorFrom20480To24576.tile24576
