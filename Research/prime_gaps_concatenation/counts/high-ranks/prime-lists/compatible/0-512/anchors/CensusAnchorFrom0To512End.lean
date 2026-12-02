import CensusAnchorFrom0To512Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom0To512
theorem tile0 : (11603927039:ℕ).primeCounting=524478884 := by
  have h:=sound 689 (by decide)
  have coords : (rows 689).x=11603927039 ∧ (rows 689).p=107719 ∧ (rows 689).val=524468634 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (107719:ℕ).primeCounting=(107721:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 107719 (by decide),←DirectIn15Rank14Grid50.ranks 107721 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 107719≤107721) flat 11603927039).symm.trans h.symm
  have small : (107721:ℕ).primeCounting=10251 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile512 : (11666841599:ℕ).primeCounting=527192998 := by
  have h:=sound 1381 (by decide)
  have coords : (rows 1381).x=11666841599 ∧ (rows 1381).p=108013 ∧ (rows 1381).val=527182722 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (108013:ℕ).primeCounting=(108013:ℕ).primeCounting := by
    rfl
  have hphi:= (phi_flat (by decide : 108013≤108013) flat 11666841599).symm.trans h.symm
  have small : (108013:ℕ).primeCounting=10277 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom0To512
#print axioms FiroozCount.CensusAnchorFrom0To512.tile0
#print axioms FiroozCount.CensusAnchorFrom0To512.tile512
