import CensusAnchorFrom512To1024Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom512To1024
theorem tile512 : (11666841599:ℕ).primeCounting=527192998 := by
  have h:=sound 691 (by decide)
  have coords : (rows 691).x=11666841599 ∧ (rows 691).p=108013 ∧ (rows 691).val=527182722 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (108013:ℕ).primeCounting=(108013:ℕ).primeCounting := by
    rfl
  have hphi:= (phi_flat (by decide : 108013≤108013) flat 11666841599).symm.trans h.symm
  have small : (108013:ℕ).primeCounting=10277 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile1024 : (11729756159:ℕ).primeCounting=529907158 := by
  have h:=sound 1385 (by decide)
  have coords : (rows 1385).x=11729756159 ∧ (rows 1385).p=108301 ∧ (rows 1385).val=529896854 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (108301:ℕ).primeCounting=(108303:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 108301 (by decide),←DirectIn15Rank14Grid50.ranks 108303 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 108301≤108303) flat 11729756159).symm.trans h.symm
  have small : (108303:ℕ).primeCounting=10305 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom512To1024
#print axioms FiroozCount.CensusAnchorFrom512To1024.tile512
#print axioms FiroozCount.CensusAnchorFrom512To1024.tile1024
