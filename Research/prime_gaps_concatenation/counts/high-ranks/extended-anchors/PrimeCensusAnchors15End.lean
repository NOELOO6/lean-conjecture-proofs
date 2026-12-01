import PrimeCensusAnchors15Phi
import RankAnchor
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem tile8192 : (12610559999:ℕ).primeCounting=567836508 := by
  have h:=sound 717 (by decide)
  have coords : (rows 717).x=12610559999 ∧ (rows 717).p=112291 ∧ (rows 717).val=567825861 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (112291:ℕ).primeCounting=(112296:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 112291 (by decide),←DirectIn15Rank14Grid50.ranks 112296 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 112291≤112296) flat 12610559999).symm.trans h.symm
  have small : (112296:ℕ).primeCounting=10648 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile12288 : (13113876479:ℕ).primeCounting=589458154 := by
  have h:=sound 1448 (by decide)
  have coords : (rows 1448).x=13113876479 ∧ (rows 1448).p=114493 ∧ (rows 1448).val=589447325 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (114493:ℕ).primeCounting=(114515:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 114493 (by decide),←DirectIn15Rank14Grid50.ranks 114515 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 114493≤114515) flat 13113876479).symm.trans h.symm
  have small : (114515:ℕ).primeCounting=10830 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile16384 : (13617192959:ℕ).primeCounting=611045559 := by
  have h:=sound 2194 (by decide)
  have coords : (rows 2194).x=13617192959 ∧ (rows 2194).p=116689 ∧ (rows 2194).val=611034542 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (116689:ℕ).primeCounting=(116692:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 116689 (by decide),←DirectIn15Rank14Grid50.ranks 116692 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 116689≤116692) flat 13617192959).symm.trans h.symm
  have small : (116692:ℕ).primeCounting=11018 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile24576 : (14623825919:ℕ).primeCounting=654117226 := by
  have h:=sound 2971 (by decide)
  have coords : (rows 2971).x=14623825919 ∧ (rows 2971).p=120929 ∧ (rows 2971).val=654105844 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (120929:ℕ).primeCounting=(120929:ℕ).primeCounting := by
    rfl
  have hphi:= (phi_flat (by decide : 120929≤120929) flat 14623825919).symm.trans h.symm
  have small : (120929:ℕ).primeCounting=11383 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile32768 : (15630458879:ℕ).primeCounting=697065115 := by
  have h:=sound 3770 (by decide)
  have coords : (rows 3770).x=15630458879 ∧ (rows 3770).p=125017 ∧ (rows 3770).val=697053380 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (125017:ℕ).primeCounting=(125021:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 125017 (by decide),←DirectIn15Rank14Grid50.ranks 125021 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 125017≤125021) flat 15630458879).symm.trans h.symm
  have small : (125021:ℕ).primeCounting=11736 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile49152 : (17643724799:ℕ).primeCounting=782608710 := by
  have h:=sound 4621 (by decide)
  have coords : (rows 4621).x=17643724799 ∧ (rows 4621).p=132817 ∧ (rows 4621).val=782596313 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (132817:ℕ).primeCounting=(132829:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 132817 (by decide),←DirectIn15Rank14Grid50.ranks 132829 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 132817≤132829) flat 17643724799).symm.trans h.symm
  have small : (132829:ℕ).primeCounting=12398 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile65536 : (19656990719:ℕ).primeCounting=867740741 := by
  have h:=sound 5534 (by decide)
  have coords : (rows 5534).x=19656990719 ∧ (rows 5534).p=140197 ∧ (rows 5534).val=867727718 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (140197:ℕ).primeCounting=(140203:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 140197 (by decide),←DirectIn15Rank14Grid50.ranks 140203 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 140197≤140203) flat 19656990719).symm.trans h.symm
  have small : (140203:ℕ).primeCounting=13024 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile98304 : (23683522559:ℕ).primeCounting=1036941837 := by
  have h:=sound 6569 (by decide)
  have coords : (rows 6569).x=23683522559 ∧ (rows 6569).p=153889 ∧ (rows 6569).val=1036927659 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (153889:ℕ).primeCounting=(153894:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 153889 (by decide),←DirectIn15Rank14Grid50.ranks 153894 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 153889≤153894) flat 23683522559).symm.trans h.symm
  have small : (153894:ℕ).primeCounting=14179 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile131072 : (27710054399:ℕ).primeCounting=1204933133 := by
  have h:=sound 7777 (by decide)
  have coords : (rows 7777).x=27710054399 ∧ (rows 7777).p=166457 ∧ (rows 7777).val=1204917925 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (166457:ℕ).primeCounting=(166463:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 166457 (by decide),←DirectIn15Rank14Grid50.ranks 166463 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 166457≤166463) flat 27710054399).symm.trans h.symm
  have small : (166463:ℕ).primeCounting=15209 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile196608 : (35763118079:ℕ).primeCounting=1538009255 := by
  have h:=sound 9563 (by decide)
  have coords : (rows 9563).x=35763118079 ∧ (rows 9563).p=189067 ∧ (rows 9563).val=1537992167 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (189067:ℕ).primeCounting=(189111:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 189067 (by decide),←DirectIn15Rank14Grid50.ranks 189111 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 189067≤189111) flat 35763118079).symm.trans h.symm
  have small : (189111:ℕ).primeCounting=17089 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile245760 : (41802915839:ℕ).primeCounting=1785740913 := by
  have h:=sound 11954 (by decide)
  have coords : (rows 11954).x=41802915839 ∧ (rows 11954).p=204443 ∧ (rows 11954).val=1785722574 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (204443:ℕ).primeCounting=(204457:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 204443 (by decide),←DirectIn15Rank14Grid50.ranks 204457 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 204443≤204457) flat 41802915839).symm.trans h.symm
  have small : (204457:ℕ).primeCounting=18340 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
theorem tile283295 : (46415216639:ℕ).primeCounting=1973923502 := by
  have h:=sound 14909 (by decide)
  have coords : (rows 14909).x=46415216639 ∧ (rows 14909).p=215417 ∧ (rows 14909).val=1973904260 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  have flat : (215417:ℕ).primeCounting=(215441:ℕ).primeCounting := by
    rw [←DirectIn15Rank14Grid50.ranks 215417 (by decide),←DirectIn15Rank14Grid50.ranks 215441 (by decide)];decide +kernel
  have hphi:= (phi_flat (by decide : 215417≤215441) flat 46415216639).symm.trans h.symm
  have small : (215441:ℕ).primeCounting=19243 := by rw [←DirectIn15Rank14Grid50.ranks _ (by decide)];decide +kernel
  exact rank_from_rough (by decide) (by decide) (by decide) small hphi
end FiroozCount.PrimeCensusAnchors15
#print axioms FiroozCount.PrimeCensusAnchors15.tile8192
#print axioms FiroozCount.PrimeCensusAnchors15.tile12288
#print axioms FiroozCount.PrimeCensusAnchors15.tile16384
#print axioms FiroozCount.PrimeCensusAnchors15.tile24576
#print axioms FiroozCount.PrimeCensusAnchors15.tile32768
#print axioms FiroozCount.PrimeCensusAnchors15.tile49152
#print axioms FiroozCount.PrimeCensusAnchors15.tile65536
#print axioms FiroozCount.PrimeCensusAnchors15.tile98304
#print axioms FiroozCount.PrimeCensusAnchors15.tile131072
#print axioms FiroozCount.PrimeCensusAnchors15.tile196608
#print axioms FiroozCount.PrimeCensusAnchors15.tile245760
#print axioms FiroozCount.PrimeCensusAnchors15.tile283295
