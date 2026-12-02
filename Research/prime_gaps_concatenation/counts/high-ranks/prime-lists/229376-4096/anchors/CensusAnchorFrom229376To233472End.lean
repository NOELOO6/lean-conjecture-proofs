import CensusAnchorFrom229376To233472Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom229376To233472
theorem tile229376 : (39789649919:ℕ).primeCounting=1703337333 := by
  have h:=sound 2160 (by decide)
  have coords : (rows 2160).x=39789649919 ∧ (rows 2160).p=199457 ∧ (rows 2160).val=1703319394 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (199457:ℕ).primeCounting=(199473:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 199457 (by decide),←DirectIn15Rank14Grid50.ranks 199473 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 199457≤199473) flat 39789649919).symm.trans h.symm
  have small : (199473:ℕ).primeCounting=17940 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile233472 : (40292966399:ℕ).primeCounting=1723953703 := by
  have h:=sound 4386 (by decide)
  have coords : (rows 4386).x=40292966399 ∧ (rows 4386).p=200731 ∧ (rows 4386).val=1723935663 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (200731:ℕ).primeCounting=(200731:ℕ).primeCounting := by
    rfl
  have hphi:= (phi_flat (by decide : 200731≤200731) flat 40292966399).symm.trans h.symm
  have small : (200731:ℕ).primeCounting=18041 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom229376To233472
#print axioms FiroozCount.CensusAnchorFrom229376To233472.tile229376
#print axioms FiroozCount.CensusAnchorFrom229376To233472.tile233472
