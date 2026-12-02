import CensusAnchorFrom118784To122880Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom118784To122880
theorem tile118784 : (26200104959:ℕ).primeCounting=1142060462 := by
  have h:=sound 1128 (by decide)
  have coords : (rows 1128).x=26200104959 ∧ (rows 1128).p=161839 ∧ (rows 1128).val=1142045625 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (161839:ℕ).primeCounting=(161864:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 161839 (by decide),←DirectIn15Rank14Grid50.ranks 161864 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 161839≤161864) flat 26200104959).symm.trans h.symm
  have small : (161864:ℕ).primeCounting=14838 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile122880 : (26703421439:ℕ).primeCounting=1163035551 := by
  have h:=sound 2288 (by decide)
  have coords : (rows 2288).x=26703421439 ∧ (rows 2288).p=163411 ∧ (rows 2288).val=1163020585 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (163411:ℕ).primeCounting=(163411:ℕ).primeCounting := by
    rfl
  have hphi:= (phi_flat (by decide : 163411≤163411) flat 26703421439).symm.trans h.symm
  have small : (163411:ℕ).primeCounting=14967 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom118784To122880
#print axioms FiroozCount.CensusAnchorFrom118784To122880.tile118784
#print axioms FiroozCount.CensusAnchorFrom118784To122880.tile122880
