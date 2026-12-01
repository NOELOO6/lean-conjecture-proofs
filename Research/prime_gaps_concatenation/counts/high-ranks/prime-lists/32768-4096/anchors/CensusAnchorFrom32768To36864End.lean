import CensusAnchorFrom32768To36864Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom32768To36864
theorem tile32768 : (15630458879:ℕ).primeCounting=697065115 := by
  have h:=sound 798 (by decide)
  have coords : (rows 798).x=15630458879 ∧ (rows 798).p=125017 ∧ (rows 798).val=697053380 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (125017:ℕ).primeCounting=(125021:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 125017 (by decide),←DirectIn15Rank14Grid50.ranks 125021 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 125017≤125021) flat 15630458879).symm.trans h.symm
  have small : (125021:ℕ).primeCounting=11736 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile36864 : (16133775359:ℕ).primeCounting=718492777 := by
  have h:=sound 1609 (by decide)
  have coords : (rows 1609).x=16133775359 ∧ (rows 1609).p=126989 ∧ (rows 1609).val=718480877 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (126989:ℕ).primeCounting=(127018:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 126989 (by decide),←DirectIn15Rank14Grid50.ranks 127018 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 126989≤127018) flat 16133775359).symm.trans h.symm
  have small : (127018:ℕ).primeCounting=11901 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.CensusAnchorFrom32768To36864
#print axioms FiroozCount.CensusAnchorFrom32768To36864.tile32768
#print axioms FiroozCount.CensusAnchorFrom32768To36864.tile36864
