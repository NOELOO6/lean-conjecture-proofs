import CensusAnchorFrom270336To274432Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom270336To274432
theorem tile270336 : (44822814719:ℕ).primeCounting=1909045923 := by
  have h:=sound 2752 (by decide)
  have coords : (rows 2752).x=44822814719 ∧ (rows 2752).p=211711 ∧ (rows 2752).val=1909026972 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (211711:ℕ).primeCounting=(211713:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 211711 (by decide),←DirectIn15Rank14Grid50.ranks 211713 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 211711≤211713) flat 44822814719).symm.trans h.symm
  have small : (211713:ℕ).primeCounting=18952 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile274432 : (45326131199:ℕ).primeCounting=1929562516 := by
  have h:=sound 5540 (by decide)
  have coords : (rows 5540).x=45326131199 ∧ (rows 5540).p=212897 ∧ (rows 5540).val=1929543479 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (212897:ℕ).primeCounting=(212899:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 212897 (by decide),←DirectIn15Rank14Grid50.ranks 212899 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 212897≤212899) flat 45326131199).symm.trans h.symm
  have small : (212899:ℕ).primeCounting=19038 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom270336To274432
#print axioms FiroozCount.CensusAnchorFrom270336To274432.tile270336
#print axioms FiroozCount.CensusAnchorFrom270336To274432.tile274432
