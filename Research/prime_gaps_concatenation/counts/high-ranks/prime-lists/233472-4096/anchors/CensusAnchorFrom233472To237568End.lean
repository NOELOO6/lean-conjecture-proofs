import CensusAnchorFrom233472To237568Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom233472To237568
theorem tile233472 : (40292966399:ℕ).primeCounting=1723953703 := by
  have h:=sound 2225 (by decide)
  have coords : (rows 2225).x=40292966399 ∧ (rows 2225).p=200731 ∧ (rows 2225).val=1723935663 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (200731:ℕ).primeCounting=(200731:ℕ).primeCounting := by
    rfl
  have hphi:= (phi_flat (by decide : 200731≤200731) flat 40292966399).symm.trans h.symm
  have small : (200731:ℕ).primeCounting=18041 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile237568 : (40796282879:ℕ).primeCounting=1744561828 := by
  have h:=sound 4495 (by decide)
  have coords : (rows 4495).x=40796282879 ∧ (rows 4495).p=201979 ∧ (rows 4495).val=1744543682 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (201979:ℕ).primeCounting=(201980:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 201979 (by decide),←DirectIn15Rank14Grid50.ranks 201980 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 201979≤201980) flat 40796282879).symm.trans h.symm
  have small : (201980:ℕ).primeCounting=18147 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom233472To237568
#print axioms FiroozCount.CensusAnchorFrom233472To237568.tile233472
#print axioms FiroozCount.CensusAnchorFrom233472To237568.tile237568
