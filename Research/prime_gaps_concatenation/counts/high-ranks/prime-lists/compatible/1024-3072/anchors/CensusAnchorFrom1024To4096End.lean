import CensusAnchorFrom1024To4096Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom1024To4096
theorem tile1024 : (11729756159:ℕ).primeCounting=529907158 := by
  have h:=sound 693 (by decide)
  have coords : (rows 693).x=11729756159 ∧ (rows 693).p=108301 ∧ (rows 693).val=529896854 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (108301:ℕ).primeCounting=(108303:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 108301 (by decide),←DirectIn15Rank14Grid50.ranks 108303 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 108301≤108303) flat 11729756159).symm.trans h.symm
  have small : (108303:ℕ).primeCounting=10305 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile4096 : (12107243519:ℕ).primeCounting=546176346 := by
  have h:=sound 1399 (by decide)
  have coords : (rows 1399).x=12107243519 ∧ (rows 1399).p=110023 ∧ (rows 1399).val=546165892 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (110023:ℕ).primeCounting=(110032:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 110023 (by decide),←DirectIn15Rank14Grid50.ranks 110032 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 110023≤110032) flat 12107243519).symm.trans h.symm
  have small : (110032:ℕ).primeCounting=10455 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom1024To4096
#print axioms FiroozCount.CensusAnchorFrom1024To4096.tile1024
#print axioms FiroozCount.CensusAnchorFrom1024To4096.tile4096
