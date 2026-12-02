import CensusAnchorFrom61440To65536Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom61440To65536
theorem tile61440 : (19153674239:ℕ).primeCounting=846493163 := by
  have h:=sound 890 (by decide)
  have coords : (rows 890).x=19153674239 ∧ (rows 890).p=138389 ∧ (rows 890).val=846480290 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (138389:ℕ).primeCounting=(138396:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 138389 (by decide),←DirectIn15Rank14Grid50.ranks 138396 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 138389≤138396) flat 19153674239).symm.trans h.symm
  have small : (138396:ℕ).primeCounting=12874 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile65536 : (19656990719:ℕ).primeCounting=867740741 := by
  have h:=sound 1803 (by decide)
  have coords : (rows 1803).x=19656990719 ∧ (rows 1803).p=140197 ∧ (rows 1803).val=867727718 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (140197:ℕ).primeCounting=(140203:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 140197 (by decide),←DirectIn15Rank14Grid50.ranks 140203 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 140197≤140203) flat 19656990719).symm.trans h.symm
  have small : (140203:ℕ).primeCounting=13024 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom61440To65536
#print axioms FiroozCount.CensusAnchorFrom61440To65536.tile61440
#print axioms FiroozCount.CensusAnchorFrom61440To65536.tile65536
