import PrimeCensusAnchors15Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem tile0 : (11603927039:ℕ).primeCounting=524478884 := by
  have h:=sound 689 (by decide)
  have coords : (rows 689).x=11603927039 ∧ (rows 689).p=107719 ∧ (rows 689).val=524468634 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (107719:ℕ).primeCounting=(107721:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 107719 (by decide),←DirectIn15Rank14Grid50.ranks 107721 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 107719≤107721) flat 11603927039).symm.trans h.symm
  have small : (107721:ℕ).primeCounting=10251 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile128 : (11619655679:ℕ).primeCounting=525156730 := by
  have h:=sound 1380 (by decide)
  have coords : (rows 1380).x=11619655679 ∧ (rows 1380).p=107791 ∧ (rows 1380).val=525146474 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (107791:ℕ).primeCounting=(107794:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 107791 (by decide),←DirectIn15Rank14Grid50.ranks 107794 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 107791≤107794) flat 11619655679).symm.trans h.symm
  have small : (107794:ℕ).primeCounting=10257 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile512 : (11666841599:ℕ).primeCounting=527192998 := by
  have h:=sound 2072 (by decide)
  have coords : (rows 2072).x=11666841599 ∧ (rows 2072).p=108013 ∧ (rows 2072).val=527182722 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (108013:ℕ).primeCounting=(108013:ℕ).primeCounting := by
    rfl
  have hphi:= (phi_flat (by decide : 108013≤108013) flat 11666841599).symm.trans h.symm
  have small : (108013:ℕ).primeCounting=10277 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile1024 : (11729756159:ℕ).primeCounting=529907158 := by
  have h:=sound 2766 (by decide)
  have coords : (rows 2766).x=11729756159 ∧ (rows 2766).p=108301 ∧ (rows 2766).val=529896854 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (108301:ℕ).primeCounting=(108303:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 108301 (by decide),←DirectIn15Rank14Grid50.ranks 108303 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 108301≤108303) flat 11729756159).symm.trans h.symm
  have small : (108303:ℕ).primeCounting=10305 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile4096 : (12107243519:ℕ).primeCounting=546176346 := by
  have h:=sound 3472 (by decide)
  have coords : (rows 3472).x=12107243519 ∧ (rows 3472).p=110023 ∧ (rows 3472).val=546165892 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (110023:ℕ).primeCounting=(110032:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 110023 (by decide),←DirectIn15Rank14Grid50.ranks 110032 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 110023≤110032) flat 12107243519).symm.trans h.symm
  have small : (110032:ℕ).primeCounting=10455 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile8192 : (12610559999:ℕ).primeCounting=567836508 := by
  have h:=sound 4190 (by decide)
  have coords : (rows 4190).x=12610559999 ∧ (rows 4190).p=112291 ∧ (rows 4190).val=567825861 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (112291:ℕ).primeCounting=(112296:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 112291 (by decide),←DirectIn15Rank14Grid50.ranks 112296 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 112291≤112296) flat 12610559999).symm.trans h.symm
  have small : (112296:ℕ).primeCounting=10648 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.PrimeCensusAnchors15
#print axioms FiroozCount.PrimeCensusAnchors15.tile0
#print axioms FiroozCount.PrimeCensusAnchors15.tile128
#print axioms FiroozCount.PrimeCensusAnchors15.tile512
#print axioms FiroozCount.PrimeCensusAnchors15.tile1024
#print axioms FiroozCount.PrimeCensusAnchors15.tile4096
#print axioms FiroozCount.PrimeCensusAnchors15.tile8192
