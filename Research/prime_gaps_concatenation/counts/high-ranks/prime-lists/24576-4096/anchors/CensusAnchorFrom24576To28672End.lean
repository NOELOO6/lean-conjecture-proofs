import CensusAnchorFrom24576To28672Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom24576To28672
theorem tile24576 : (14623825919:ℕ).primeCounting=654117226 := by
  have h:=sound 776 (by decide)
  have coords : (rows 776).x=14623825919 ∧ (rows 776).p=120929 ∧ (rows 776).val=654105844 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (120929:ℕ).primeCounting=(120929:ℕ).primeCounting := by
    rfl
  have hphi:= (phi_flat (by decide : 120929≤120929) flat 14623825919).symm.trans h.symm
  have small : (120929:ℕ).primeCounting=11383 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile28672 : (15127142399:ℕ).primeCounting=675606633 := by
  have h:=sound 1561 (by decide)
  have coords : (rows 1561).x=15127142399 ∧ (rows 1561).p=122971 ∧ (rows 1561).val=675595071 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (122971:ℕ).primeCounting=(122992:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 122971 (by decide),←DirectIn15Rank14Grid50.ranks 122992 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 122971≤122992) flat 15127142399).symm.trans h.symm
  have small : (122992:ℕ).primeCounting=11563 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom24576To28672
#print axioms FiroozCount.CensusAnchorFrom24576To28672.tile24576
#print axioms FiroozCount.CensusAnchorFrom24576To28672.tile28672
