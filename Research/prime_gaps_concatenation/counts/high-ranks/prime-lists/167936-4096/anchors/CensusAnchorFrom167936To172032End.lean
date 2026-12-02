import CensusAnchorFrom167936To172032Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom167936To172032
theorem tile167936 : (32239902719:ℕ).primeCounting=1392715326 := by
  have h:=sound 1496 (by decide)
  have coords : (rows 1496).x=32239902719 ∧ (rows 1496).p=179549 ∧ (rows 1496).val=1392699030 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (179549:ℕ).primeCounting=(179554:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 179549 (by decide),←DirectIn15Rank14Grid50.ranks 179554 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 179549≤179554) flat 32239902719).symm.trans h.symm
  have small : (179554:ℕ).primeCounting=16297 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile172032 : (32743219199:ℕ).primeCounting=1413509260 := by
  have h:=sound 3038 (by decide)
  have coords : (rows 3038).x=32743219199 ∧ (rows 3038).p=180949 ∧ (rows 3038).val=1413492849 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (180949:ℕ).primeCounting=(180950:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 180949 (by decide),←DirectIn15Rank14Grid50.ranks 180950 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 180949≤180950) flat 32743219199).symm.trans h.symm
  have small : (180950:ℕ).primeCounting=16412 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom167936To172032
#print axioms FiroozCount.CensusAnchorFrom167936To172032.tile167936
#print axioms FiroozCount.CensusAnchorFrom167936To172032.tile172032
