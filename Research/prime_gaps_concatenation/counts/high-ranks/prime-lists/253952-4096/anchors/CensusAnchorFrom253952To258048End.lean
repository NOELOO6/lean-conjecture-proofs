import CensusAnchorFrom253952To258048Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom253952To258048
theorem tile253952 : (42809548799:ℕ).primeCounting=1826880540 := by
  have h:=sound 2500 (by decide)
  have coords : (rows 2500).x=42809548799 ∧ (rows 2500).p=206897 ∧ (rows 2500).val=1826862003 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (206897:ℕ).primeCounting=(206904:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 206897 (by decide),←DirectIn15Rank14Grid50.ranks 206904 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 206897≤206904) flat 42809548799).symm.trans h.symm
  have small : (206904:ℕ).primeCounting=18538 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile258048 : (43312865279:ℕ).primeCounting=1847434448 := by
  have h:=sound 5057 (by decide)
  have coords : (rows 5057).x=43312865279 ∧ (rows 5057).p=208111 ∧ (rows 5057).val=1847415805 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (208111:ℕ).primeCounting=(208117:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 208111 (by decide),←DirectIn15Rank14Grid50.ranks 208117 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 208111≤208117) flat 43312865279).symm.trans h.symm
  have small : (208117:ℕ).primeCounting=18644 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom253952To258048
#print axioms FiroozCount.CensusAnchorFrom253952To258048.tile253952
#print axioms FiroozCount.CensusAnchorFrom253952To258048.tile258048
