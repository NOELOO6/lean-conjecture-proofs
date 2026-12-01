import CoveredRanks15Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CoveredRanks15
theorem left : (11603927039:ℕ).primeCounting=524478884 := by
  have h:=sound 689 (by decide)
  have coords : (rows 689).x=11603927039 ∧ (rows 689).p=107719 ∧ (rows 689).val=524468634 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (107719:ℕ).primeCounting=(107721:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 107719 (by decide),←DirectIn15Rank14Grid50.ranks 107721 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 107719≤107721) flat 11603927039).symm.trans h.symm
  have small : (107721:ℕ).primeCounting=10251 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem right : (46415216639:ℕ).primeCounting=1973923502 := by
  have h:=sound 3644 (by decide)
  have coords : (rows 3644).x=46415216639 ∧ (rows 3644).p=215417 ∧ (rows 3644).val=1973904260 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (215417:ℕ).primeCounting=(215441:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 215417 (by decide),←DirectIn15Rank14Grid50.ranks 215441 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 215417≤215441) flat 46415216639).symm.trans h.symm
  have small : (215441:ℕ).primeCounting=19243 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CoveredRanks15
#print axioms FiroozCount.CoveredRanks15.left
#print axioms FiroozCount.CoveredRanks15.right
