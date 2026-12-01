import HighLossRanks15Phi
import RankAnchor
import PortableJumps
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem rank215447 : (46415127618:ℕ).primeCounting=1973919961 := by
  have h:=sound 2954 (by decide)
  have coords : (rows 2954).x=46415127618 ∧ (rows 2954).p=215417 ∧ (rows 2954).val=1973900719 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (215417:ℕ).primeCounting=(215441:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 215417 (by decide),←DirectIn15Rank14Grid50.ranks 215441 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 215417≤215441) flat 46415127618).symm.trans h.symm
  have small : (215441:ℕ).primeCounting=19243 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem rank215459 : (46412542525:ℕ).primeCounting=1973814680 := by
  have h:=sound 5909 (by decide)
  have coords : (rows 5909).x=46412542525 ∧ (rows 5909).p=215417 ∧ (rows 5909).val=1973795438 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (215417:ℕ).primeCounting=(215435:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 215417 (by decide),←DirectIn15Rank14Grid50.ranks 215435 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 215417≤215435) flat 46412542525).symm.trans h.symm
  have small : (215435:ℕ).primeCounting=19243 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem rank215461 : (46412111704:ℕ).primeCounting=1973797206 := by
  have h:=sound 8864 (by decide)
  have coords : (rows 8864).x=46412111704 ∧ (rows 8864).p=215417 ∧ (rows 8864).val=1973777964 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (215417:ℕ).primeCounting=(215434:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 215417 (by decide),←DirectIn15Rank14Grid50.ranks 215434 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 215417≤215434) flat 46412111704).symm.trans h.symm
  have small : (215434:ℕ).primeCounting=19243 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem rank215471 : (46409957720:ℕ).primeCounting=1973709330 := by
  have h:=sound 11819 (by decide)
  have coords : (rows 11819).x=46409957720 ∧ (rows 11819).p=215417 ∧ (rows 11819).val=1973690088 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (215417:ℕ).primeCounting=(215429:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 215417 (by decide),←DirectIn15Rank14Grid50.ranks 215429 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 215417≤215429) flat 46409957720).symm.trans h.symm
  have small : (215429:ℕ).primeCounting=19243 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem rank215483 : (46407373203:ℕ).primeCounting=1973604212 := by
  have h:=sound 14774 (by decide)
  have coords : (rows 14774).x=46407373203 ∧ (rows 14774).p=215417 ∧ (rows 14774).val=1973584970 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (215417:ℕ).primeCounting=(215423:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 215417 (by decide),←DirectIn15Rank14Grid50.ranks 215423 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 215417≤215423) flat 46407373203).symm.trans h.symm
  have small : (215423:ℕ).primeCounting=19243 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem rank215497 : (46404358297:ℕ).primeCounting=1973481148 := by
  have h:=sound 17729 (by decide)
  have coords : (rows 17729).x=46404358297 ∧ (rows 17729).p=215399 ∧ (rows 17729).val=1973461907 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (215399:ℕ).primeCounting=(215416:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 215399 (by decide),←DirectIn15Rank14Grid50.ranks 215416 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 215399≤215416) flat 46404358297).symm.trans h.symm
  have small : (215416:ℕ).primeCounting=19242 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem rank215503 : (46403066314:ℕ).primeCounting=1973428625 := by
  have h:=sound 20684 (by decide)
  have coords : (rows 20684).x=46403066314 ∧ (rows 20684).p=215399 ∧ (rows 20684).val=1973409384 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (215399:ℕ).primeCounting=(215413:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 215399 (by decide),←DirectIn15Rank14Grid50.ranks 215413 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 215399≤215413) flat 46403066314).symm.trans h.symm
  have small : (215413:ℕ).primeCounting=19242 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem rank215507 : (46402205032:ℕ).primeCounting=1973393681 := by
  have h:=sound 23639 (by decide)
  have coords : (rows 23639).x=46402205032 ∧ (rows 23639).p=215399 ∧ (rows 23639).val=1973374440 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (215399:ℕ).primeCounting=(215411:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 215399 (by decide),←DirectIn15Rank14Grid50.ranks 215411 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 215399≤215411) flat 46402205032).symm.trans h.symm
  have small : (215411:ℕ).primeCounting=19242 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem loss215447 : primeLoss 9999999999999999 861772 215447=1973900718 := by
  have sm : (215447-1:ℕ).primeCounting=19244 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  have big : (9999999999999999/215447:ℕ).primeCounting=1973919961 := rank215447
  rw [upper_direct_loss (pc:=Nat.primeCounting) (cap:=9999999999999999) (fun _ _=>rfl) (by decide) (by decide) (by decide) (by decide) (by decide),easyPhi,if_neg (by decide),sm,big]
theorem loss215459 : primeLoss 9999999999999999 861772 215459=1973795436 := by
  have sm : (215459-1:ℕ).primeCounting=19245 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  have big : (9999999999999999/215459:ℕ).primeCounting=1973814680 := rank215459
  rw [upper_direct_loss (pc:=Nat.primeCounting) (cap:=9999999999999999) (fun _ _=>rfl) (by decide) (by decide) (by decide) (by decide) (by decide),easyPhi,if_neg (by decide),sm,big]
theorem loss215461 : primeLoss 9999999999999999 861772 215461=1973777961 := by
  have sm : (215461-1:ℕ).primeCounting=19246 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  have big : (9999999999999999/215461:ℕ).primeCounting=1973797206 := rank215461
  rw [upper_direct_loss (pc:=Nat.primeCounting) (cap:=9999999999999999) (fun _ _=>rfl) (by decide) (by decide) (by decide) (by decide) (by decide),easyPhi,if_neg (by decide),sm,big]
theorem loss215471 : primeLoss 9999999999999999 861772 215471=1973690084 := by
  have sm : (215471-1:ℕ).primeCounting=19247 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  have big : (9999999999999999/215471:ℕ).primeCounting=1973709330 := rank215471
  rw [upper_direct_loss (pc:=Nat.primeCounting) (cap:=9999999999999999) (fun _ _=>rfl) (by decide) (by decide) (by decide) (by decide) (by decide),easyPhi,if_neg (by decide),sm,big]
theorem loss215483 : primeLoss 9999999999999999 861772 215483=1973584965 := by
  have sm : (215483-1:ℕ).primeCounting=19248 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  have big : (9999999999999999/215483:ℕ).primeCounting=1973604212 := rank215483
  rw [upper_direct_loss (pc:=Nat.primeCounting) (cap:=9999999999999999) (fun _ _=>rfl) (by decide) (by decide) (by decide) (by decide) (by decide),easyPhi,if_neg (by decide),sm,big]
theorem loss215497 : primeLoss 9999999999999999 861772 215497=1973461900 := by
  have sm : (215497-1:ℕ).primeCounting=19249 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  have big : (9999999999999999/215497:ℕ).primeCounting=1973481148 := rank215497
  rw [upper_direct_loss (pc:=Nat.primeCounting) (cap:=9999999999999999) (fun _ _=>rfl) (by decide) (by decide) (by decide) (by decide) (by decide),easyPhi,if_neg (by decide),sm,big]
theorem loss215503 : primeLoss 9999999999999999 861772 215503=1973409376 := by
  have sm : (215503-1:ℕ).primeCounting=19250 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  have big : (9999999999999999/215503:ℕ).primeCounting=1973428625 := rank215503
  rw [upper_direct_loss (pc:=Nat.primeCounting) (cap:=9999999999999999) (fun _ _=>rfl) (by decide) (by decide) (by decide) (by decide) (by decide),easyPhi,if_neg (by decide),sm,big]
theorem loss215507 : primeLoss 9999999999999999 861772 215507=1973374431 := by
  have sm : (215507-1:ℕ).primeCounting=19251 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  have big : (9999999999999999/215507:ℕ).primeCounting=1973393681 := rank215507
  rw [upper_direct_loss (pc:=Nat.primeCounting) (cap:=9999999999999999) (fun _ _=>rfl) (by decide) (by decide) (by decide) (by decide) (by decide),easyPhi,if_neg (by decide),sm,big]
theorem sum_losses : primeLoss 9999999999999999 861772 215447 + primeLoss 9999999999999999 861772 215459 + primeLoss 9999999999999999 861772 215461 + primeLoss 9999999999999999 861772 215471 + primeLoss 9999999999999999 861772 215483 + primeLoss 9999999999999999 861772 215497 + primeLoss 9999999999999999 861772 215503 + primeLoss 9999999999999999 861772 215507 = 15788994871 := by
  rw [loss215447, loss215459, loss215461, loss215471, loss215483, loss215497, loss215503, loss215507]
end FiroozCount.HighLossRanks15
#print axioms FiroozCount.HighLossRanks15.sum_losses
