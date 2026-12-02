import CensusAnchorFrom131072To135168Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom131072To135168
theorem tile131072 : (27710054399:ℕ).primeCounting=1204933133 := by
  have h:=sound 1207 (by decide)
  have coords : (rows 1207).x=27710054399 ∧ (rows 1207).p=166457 ∧ (rows 1207).val=1204917925 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (166457:ℕ).primeCounting=(166463:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 166457 (by decide),←DirectIn15Rank14Grid50.ranks 166463 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 166457≤166463) flat 27710054399).symm.trans h.symm
  have small : (166463:ℕ).primeCounting=15209 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile135168 : (28213370879:ℕ).primeCounting=1225856640 := by
  have h:=sound 2436 (by decide)
  have coords : (rows 2436).x=28213370879 ∧ (rows 2436).p=167953 ∧ (rows 2436).val=1225841306 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (167953:ℕ).primeCounting=(167968:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 167953 (by decide),←DirectIn15Rank14Grid50.ranks 167968 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 167953≤167968) flat 28213370879).symm.trans h.symm
  have small : (167968:ℕ).primeCounting=15335 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom131072To135168
#print axioms FiroozCount.CensusAnchorFrom131072To135168.tile131072
#print axioms FiroozCount.CensusAnchorFrom131072To135168.tile135168
