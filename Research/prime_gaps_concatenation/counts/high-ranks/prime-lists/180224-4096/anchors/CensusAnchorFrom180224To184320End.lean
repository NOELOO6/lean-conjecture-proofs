import CensusAnchorFrom180224To184320Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom180224To184320
theorem tile180224 : (33749852159:ℕ).primeCounting=1455057637 := by
  have h:=sound 1615 (by decide)
  have coords : (rows 1615).x=33749852159 ∧ (rows 1615).p=183709 ∧ (rows 1615).val=1455040995 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (183709:ℕ).primeCounting=(183711:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 183709 (by decide),←DirectIn15Rank14Grid50.ranks 183711 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 183709≤183711) flat 33749852159).symm.trans h.symm
  have small : (183711:ℕ).primeCounting=16643 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile184320 : (34253168639:ℕ).primeCounting=1475813141 := by
  have h:=sound 3254 (by decide)
  have coords : (rows 3254).x=34253168639 ∧ (rows 3254).p=185071 ∧ (rows 3254).val=1475796390 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (185071:ℕ).primeCounting=(185076:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 185071 (by decide),←DirectIn15Rank14Grid50.ranks 185076 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 185071≤185076) flat 34253168639).symm.trans h.symm
  have small : (185076:ℕ).primeCounting=16752 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom180224To184320
#print axioms FiroozCount.CensusAnchorFrom180224To184320.tile180224
#print axioms FiroozCount.CensusAnchorFrom180224To184320.tile184320
