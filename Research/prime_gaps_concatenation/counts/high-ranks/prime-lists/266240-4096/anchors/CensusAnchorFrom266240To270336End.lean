import CensusAnchorFrom266240To270336Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom266240To270336
theorem tile266240 : (44319498239:ℕ).primeCounting=1888518244 := by
  have h:=sound 2632 (by decide)
  have coords : (rows 2632).x=44319498239 ∧ (rows 2632).p=210499 ∧ (rows 2632).val=1888499390 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (210499:ℕ).primeCounting=(210521:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 210499 (by decide),←DirectIn15Rank14Grid50.ranks 210521 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 210499≤210521) flat 44319498239).symm.trans h.symm
  have small : (210521:ℕ).primeCounting=18855 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile270336 : (44822814719:ℕ).primeCounting=1909045923 := by
  have h:=sound 5385 (by decide)
  have coords : (rows 5385).x=44822814719 ∧ (rows 5385).p=211711 ∧ (rows 5385).val=1909026972 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (211711:ℕ).primeCounting=(211713:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 211711 (by decide),←DirectIn15Rank14Grid50.ranks 211713 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 211711≤211713) flat 44822814719).symm.trans h.symm
  have small : (211713:ℕ).primeCounting=18952 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom266240To270336
#print axioms FiroozCount.CensusAnchorFrom266240To270336.tile266240
#print axioms FiroozCount.CensusAnchorFrom266240To270336.tile270336
