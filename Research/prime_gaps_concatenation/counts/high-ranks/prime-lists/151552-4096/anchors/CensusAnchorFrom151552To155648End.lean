import CensusAnchorFrom151552To155648Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom151552To155648
theorem tile151552 : (30226636799:ℕ).primeCounting=1309400356 := by
  have h:=sound 1351 (by decide)
  have coords : (rows 1351).x=30226636799 ∧ (rows 1351).p=173851 ∧ (rows 1351).val=1309384536 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (173851:ℕ).primeCounting=(173858:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 173851 (by decide),←DirectIn15Rank14Grid50.ranks 173858 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 173851≤173858) flat 30226636799).symm.trans h.symm
  have small : (173858:ℕ).primeCounting=15821 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile155648 : (30729953279:ℕ).primeCounting=1330251179 := by
  have h:=sound 2744 (by decide)
  have coords : (rows 2744).x=30729953279 ∧ (rows 2744).p=175291 ∧ (rows 2744).val=1330235247 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (175291:ℕ).primeCounting=(175299:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 175291 (by decide),←DirectIn15Rank14Grid50.ranks 175299 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 175291≤175299) flat 30729953279).symm.trans h.symm
  have small : (175299:ℕ).primeCounting=15933 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom151552To155648
#print axioms FiroozCount.CensusAnchorFrom151552To155648.tile151552
#print axioms FiroozCount.CensusAnchorFrom151552To155648.tile155648
