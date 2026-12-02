import CensusAnchorFrom221184To225280Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom221184To225280
theorem tile221184 : (38783016959:ℕ).primeCounting=1662073780 := by
  have h:=sound 2093 (by decide)
  have coords : (rows 2093).x=38783016959 ∧ (rows 2093).p=196927 ∧ (rows 2093).val=1662056050 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (196927:ℕ).primeCounting=(196934:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 196927 (by decide),←DirectIn15Rank14Grid50.ranks 196934 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 196927≤196934) flat 38783016959).symm.trans h.symm
  have small : (196934:ℕ).primeCounting=17731 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile225280 : (39286333439:ℕ).primeCounting=1682709867 := by
  have h:=sound 4223 (by decide)
  have coords : (rows 4223).x=39286333439 ∧ (rows 4223).p=198197 ∧ (rows 4223).val=1682692031 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (198197:ℕ).primeCounting=(198207:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 198197 (by decide),←DirectIn15Rank14Grid50.ranks 198207 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 198197≤198207) flat 39286333439).symm.trans h.symm
  have small : (198207:ℕ).primeCounting=17837 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom221184To225280
#print axioms FiroozCount.CensusAnchorFrom221184To225280.tile221184
#print axioms FiroozCount.CensusAnchorFrom221184To225280.tile225280
