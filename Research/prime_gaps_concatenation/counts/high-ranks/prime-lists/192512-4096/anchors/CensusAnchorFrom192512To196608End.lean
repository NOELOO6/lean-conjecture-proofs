import CensusAnchorFrom192512To196608Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom192512To196608
theorem tile192512 : (35259801599:ℕ).primeCounting=1517288072 := by
  have h:=sound 1745 (by decide)
  have coords : (rows 1745).x=35259801599 ∧ (rows 1745).p=187763 ∧ (rows 1745).val=1517271089 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (187763:ℕ).primeCounting=(187775:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 187763 (by decide),←DirectIn15Rank14Grid50.ranks 187775 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 187763≤187775) flat 35259801599).symm.trans h.symm
  have small : (187775:ℕ).primeCounting=16984 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile196608 : (35763118079:ℕ).primeCounting=1538009255 := by
  have h:=sound 3531 (by decide)
  have coords : (rows 3531).x=35763118079 ∧ (rows 3531).p=189067 ∧ (rows 3531).val=1537992167 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (189067:ℕ).primeCounting=(189111:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 189067 (by decide),←DirectIn15Rank14Grid50.ranks 189111 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 189067≤189111) flat 35763118079).symm.trans h.symm
  have small : (189111:ℕ).primeCounting=17089 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom192512To196608
#print axioms FiroozCount.CensusAnchorFrom192512To196608.tile192512
#print axioms FiroozCount.CensusAnchorFrom192512To196608.tile196608
