import CensusAnchorFrom28672To32768Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom28672To32768
theorem tile28672 : (15127142399:ℕ).primeCounting=675606633 := by
  have h:=sound 784 (by decide)
  have coords : (rows 784).x=15127142399 ∧ (rows 784).p=122971 ∧ (rows 784).val=675595071 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (122971:ℕ).primeCounting=(122992:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 122971 (by decide),←DirectIn15Rank14Grid50.ranks 122992 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 122971≤122992) flat 15127142399).symm.trans h.symm
  have small : (122992:ℕ).primeCounting=11563 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile32768 : (15630458879:ℕ).primeCounting=697065115 := by
  have h:=sound 1583 (by decide)
  have coords : (rows 1583).x=15630458879 ∧ (rows 1583).p=125017 ∧ (rows 1583).val=697053380 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (125017:ℕ).primeCounting=(125021:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 125017 (by decide),←DirectIn15Rank14Grid50.ranks 125021 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 125017≤125021) flat 15630458879).symm.trans h.symm
  have small : (125021:ℕ).primeCounting=11736 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom28672To32768
#print axioms FiroozCount.CensusAnchorFrom28672To32768.tile28672
#print axioms FiroozCount.CensusAnchorFrom28672To32768.tile32768
