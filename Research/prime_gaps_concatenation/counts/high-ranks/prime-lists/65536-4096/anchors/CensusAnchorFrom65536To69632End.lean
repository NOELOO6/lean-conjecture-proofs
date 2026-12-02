import CensusAnchorFrom65536To69632Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom65536To69632
theorem tile65536 : (19656990719:ℕ).primeCounting=867740741 := by
  have h:=sound 912 (by decide)
  have coords : (rows 912).x=19656990719 ∧ (rows 912).p=140197 ∧ (rows 912).val=867727718 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (140197:ℕ).primeCounting=(140203:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 140197 (by decide),←DirectIn15Rank14Grid50.ranks 140203 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 140197≤140203) flat 19656990719).symm.trans h.symm
  have small : (140203:ℕ).primeCounting=13024 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile69632 : (20160307199:ℕ).primeCounting=888963860 := by
  have h:=sound 1835 (by decide)
  have coords : (rows 1835).x=20160307199 ∧ (rows 1835).p=141971 ∧ (rows 1835).val=888950678 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (141971:ℕ).primeCounting=(141986:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 141971 (by decide),←DirectIn15Rank14Grid50.ranks 141986 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 141971≤141986) flat 20160307199).symm.trans h.symm
  have small : (141986:ℕ).primeCounting=13183 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom65536To69632
#print axioms FiroozCount.CensusAnchorFrom65536To69632.tile65536
#print axioms FiroozCount.CensusAnchorFrom65536To69632.tile69632
