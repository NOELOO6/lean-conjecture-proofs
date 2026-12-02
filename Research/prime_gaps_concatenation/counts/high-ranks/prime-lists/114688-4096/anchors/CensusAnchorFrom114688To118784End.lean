import CensusAnchorFrom114688To118784Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom114688To118784
theorem tile114688 : (25696788479:ℕ).primeCounting=1121071496 := by
  have h:=sound 1120 (by decide)
  have coords : (rows 1120).x=25696788479 ∧ (rows 1120).p=160253 ∧ (rows 1120).val=1121056790 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (160253:ℕ).primeCounting=(160302:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 160253 (by decide),←DirectIn15Rank14Grid50.ranks 160302 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 160253≤160302) flat 25696788479).symm.trans h.symm
  have small : (160302:ℕ).primeCounting=14707 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile118784 : (26200104959:ℕ).primeCounting=1142060462 := by
  have h:=sound 2249 (by decide)
  have coords : (rows 2249).x=26200104959 ∧ (rows 2249).p=161839 ∧ (rows 2249).val=1142045625 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (161839:ℕ).primeCounting=(161864:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 161839 (by decide),←DirectIn15Rank14Grid50.ranks 161864 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 161839≤161864) flat 26200104959).symm.trans h.symm
  have small : (161864:ℕ).primeCounting=14838 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom114688To118784
#print axioms FiroozCount.CensusAnchorFrom114688To118784.tile114688
#print axioms FiroozCount.CensusAnchorFrom114688To118784.tile118784
