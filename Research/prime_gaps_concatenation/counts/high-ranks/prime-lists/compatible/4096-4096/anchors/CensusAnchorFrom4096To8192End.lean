import CensusAnchorFrom4096To8192Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom4096To8192
theorem tile4096 : (12107243519:ℕ).primeCounting=546176346 := by
  have h:=sound 705 (by decide)
  have coords : (rows 705).x=12107243519 ∧ (rows 705).p=110023 ∧ (rows 705).val=546165892 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (110023:ℕ).primeCounting=(110032:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 110023 (by decide),←DirectIn15Rank14Grid50.ranks 110032 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 110023≤110032) flat 12107243519).symm.trans h.symm
  have small : (110032:ℕ).primeCounting=10455 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile8192 : (12610559999:ℕ).primeCounting=567836508 := by
  have h:=sound 1423 (by decide)
  have coords : (rows 1423).x=12610559999 ∧ (rows 1423).p=112291 ∧ (rows 1423).val=567825861 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (112291:ℕ).primeCounting=(112296:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 112291 (by decide),←DirectIn15Rank14Grid50.ranks 112296 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 112291≤112296) flat 12610559999).symm.trans h.symm
  have small : (112296:ℕ).primeCounting=10648 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom4096To8192
#print axioms FiroozCount.CensusAnchorFrom4096To8192.tile4096
#print axioms FiroozCount.CensusAnchorFrom4096To8192.tile8192
