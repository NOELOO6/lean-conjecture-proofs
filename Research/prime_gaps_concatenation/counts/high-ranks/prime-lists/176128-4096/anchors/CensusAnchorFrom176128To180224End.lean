import CensusAnchorFrom176128To180224Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom176128To180224
theorem tile176128 : (33246535679:ℕ).primeCounting=1434292890 := by
  have h:=sound 1584 (by decide)
  have coords : (rows 1584).x=33246535679 ∧ (rows 1584).p=182333 ∧ (rows 1584).val=1434276368 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (182333:ℕ).primeCounting=(182336:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 182333 (by decide),←DirectIn15Rank14Grid50.ranks 182336 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 182333≤182336) flat 33246535679).symm.trans h.symm
  have small : (182336:ℕ).primeCounting=16523 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile180224 : (33749852159:ℕ).primeCounting=1455057637 := by
  have h:=sound 3200 (by decide)
  have coords : (rows 3200).x=33749852159 ∧ (rows 3200).p=183709 ∧ (rows 3200).val=1455040995 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (183709:ℕ).primeCounting=(183711:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 183709 (by decide),←DirectIn15Rank14Grid50.ranks 183711 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 183709≤183711) flat 33749852159).symm.trans h.symm
  have small : (183711:ℕ).primeCounting=16643 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom176128To180224
#print axioms FiroozCount.CensusAnchorFrom176128To180224.tile176128
#print axioms FiroozCount.CensusAnchorFrom176128To180224.tile180224
