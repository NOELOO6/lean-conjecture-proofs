import CensusAnchorFrom249856To253952Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom249856To253952
theorem tile249856 : (42306232319:ℕ).primeCounting=1806317230 := by
  have h:=sound 2460 (by decide)
  have coords : (rows 2460).x=42306232319 ∧ (rows 2460).p=205663 ∧ (rows 2460).val=1806298788 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (205663:ℕ).primeCounting=(205684:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 205663 (by decide),←DirectIn15Rank14Grid50.ranks 205684 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 205663≤205684) flat 42306232319).symm.trans h.symm
  have small : (205684:ℕ).primeCounting=18443 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile253952 : (42809548799:ℕ).primeCounting=1826880540 := by
  have h:=sound 4961 (by decide)
  have coords : (rows 4961).x=42809548799 ∧ (rows 4961).p=206897 ∧ (rows 4961).val=1826862003 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (206897:ℕ).primeCounting=(206904:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 206897 (by decide),←DirectIn15Rank14Grid50.ranks 206904 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 206897≤206904) flat 42809548799).symm.trans h.symm
  have small : (206904:ℕ).primeCounting=18538 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom249856To253952
#print axioms FiroozCount.CensusAnchorFrom249856To253952.tile249856
#print axioms FiroozCount.CensusAnchorFrom249856To253952.tile253952
