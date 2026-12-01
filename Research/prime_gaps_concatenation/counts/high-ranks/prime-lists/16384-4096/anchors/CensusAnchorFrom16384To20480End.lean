import CensusAnchorFrom16384To20480Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom16384To20480
theorem tile16384 : (13617192959:ℕ).primeCounting=611045559 := by
  have h:=sound 745 (by decide)
  have coords : (rows 745).x=13617192959 ∧ (rows 745).p=116689 ∧ (rows 745).val=611034542 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (116689:ℕ).primeCounting=(116692:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 116689 (by decide),←DirectIn15Rank14Grid50.ranks 116692 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 116689≤116692) flat 13617192959).symm.trans h.symm
  have small : (116692:ℕ).primeCounting=11018 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile20480 : (14120509439:ℕ).primeCounting=632595889 := by
  have h:=sound 1502 (by decide)
  have coords : (rows 1502).x=14120509439 ∧ (rows 1502).p=118819 ∧ (rows 1502).val=632584690 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (118819:ℕ).primeCounting=(118829:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 118819 (by decide),←DirectIn15Rank14Grid50.ranks 118829 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 118819≤118829) flat 14120509439).symm.trans h.symm
  have small : (118829:ℕ).primeCounting=11200 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom16384To20480
#print axioms FiroozCount.CensusAnchorFrom16384To20480.tile16384
#print axioms FiroozCount.CensusAnchorFrom16384To20480.tile20480
