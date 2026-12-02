import CensusAnchorFrom245760To249856Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom245760To249856
theorem tile245760 : (41802915839:ℕ).primeCounting=1785740913 := by
  have h:=sound 2390 (by decide)
  have coords : (rows 2390).x=41802915839 ∧ (rows 2390).p=204443 ∧ (rows 2390).val=1785722574 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (204443:ℕ).primeCounting=(204457:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 204443 (by decide),←DirectIn15Rank14Grid50.ranks 204457 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 204443≤204457) flat 41802915839).symm.trans h.symm
  have small : (204457:ℕ).primeCounting=18340 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile249856 : (42306232319:ℕ).primeCounting=1806317230 := by
  have h:=sound 4851 (by decide)
  have coords : (rows 4851).x=42306232319 ∧ (rows 4851).p=205663 ∧ (rows 4851).val=1806298788 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (205663:ℕ).primeCounting=(205684:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 205663 (by decide),←DirectIn15Rank14Grid50.ranks 205684 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 205663≤205684) flat 42306232319).symm.trans h.symm
  have small : (205684:ℕ).primeCounting=18443 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom245760To249856
#print axioms FiroozCount.CensusAnchorFrom245760To249856.tile245760
#print axioms FiroozCount.CensusAnchorFrom245760To249856.tile249856
