import CensusAnchorFrom172032To176128Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom172032To176128
theorem tile172032 : (32743219199:ℕ).primeCounting=1413509260 := by
  have h:=sound 1541 (by decide)
  have coords : (rows 1541).x=32743219199 ∧ (rows 1541).p=180949 ∧ (rows 1541).val=1413492849 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (180949:ℕ).primeCounting=(180950:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 180949 (by decide),←DirectIn15Rank14Grid50.ranks 180950 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 180949≤180950) flat 32743219199).symm.trans h.symm
  have small : (180950:ℕ).primeCounting=16412 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile176128 : (33246535679:ℕ).primeCounting=1434292890 := by
  have h:=sound 3126 (by decide)
  have coords : (rows 3126).x=33246535679 ∧ (rows 3126).p=182333 ∧ (rows 3126).val=1434276368 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (182333:ℕ).primeCounting=(182336:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 182333 (by decide),←DirectIn15Rank14Grid50.ranks 182336 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 182333≤182336) flat 33246535679).symm.trans h.symm
  have small : (182336:ℕ).primeCounting=16523 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom172032To176128
#print axioms FiroozCount.CensusAnchorFrom172032To176128.tile172032
#print axioms FiroozCount.CensusAnchorFrom172032To176128.tile176128
