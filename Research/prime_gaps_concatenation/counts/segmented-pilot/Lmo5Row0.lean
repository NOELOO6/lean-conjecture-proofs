import Lmo5Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def ps11 : List ℕ := eval% fastLevels 10
theorem ps11_ok : ps11=fastLevels 10 := by decide +kernel
def rf11 := lazyRow LanePilot.cache pc 540 11 (fun _=>ps11) 4
theorem rs11 (t : ℕ) : rf11 t=phi t (11-1).factorial :=
  lazyRow_spec (levels:=fun _=>ps11) LanePilot.valid ranks (by decide) ps11_ok ((by decide +kernel : 4=pc 10).trans (ranks _ (by decide))) t
def vm11x16 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 16 168
theorem cm11x16 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 16 168=vm11x16 := by decide +kernel
def rv11 : ℤ := vm11x16
theorem cr11 : crossed 99999 184 11=rv11 := numerical_mu_row factors factor_ok rf11 rs11 cm11x16
theorem sl11 : layerSum 99999 184 8 4=rv11 := single_layer (by decide +kernel) cr11
def ps13 : List ℕ := eval% fastLevels 12
theorem ps13_ok : ps13=fastLevels 12 := by decide +kernel
def rf13 := lazyRow LanePilot.cache pc 540 13 (fun _=>ps13) 5
theorem rs13 (t : ℕ) : rf13 t=phi t (13-1).factorial :=
  lazyRow_spec (levels:=fun _=>ps13) LanePilot.valid ranks (by decide) ps13_ok ((by decide +kernel : 5=pc 12).trans (ranks _ (by decide))) t
def vm13x14 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 14 170
theorem cm13x14 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 14 170=vm13x14 := by decide +kernel
def rv13 : ℤ := vm13x14
theorem cr13 : crossed 99999 184 13=rv13 := numerical_mu_row factors factor_ok rf13 rs13 cm13x14
theorem sl13 : layerSum 99999 184 12 2=rv13 := single_layer (by decide +kernel) cr13
def ps17 : List ℕ := eval% fastLevels 16
theorem ps17_ok : ps17=fastLevels 16 := by decide +kernel
def rf17 := lazyRow LanePilot.cache pc 540 17 (fun _=>ps17) 6
theorem rs17 (t : ℕ) : rf17 t=phi t (17-1).factorial :=
  lazyRow_spec (levels:=fun _=>ps17) LanePilot.valid ranks (by decide) ps17_ok ((by decide +kernel : 6=pc 16).trans (ranks _ (by decide))) t
def vp17x7 : ℤ := eval% sliceValues atPrime (fun q=>(rf17 (99999/(17*q)):ℤ)) 7 35
theorem cp17x7 : sliceValues atPrime (fun q=>(rf17 (99999/(17*q)):ℤ)) 7 35=vp17x7 := by decide +kernel
def rv17 : ℤ := (-(vp17x7+(0:ℤ)))
theorem cr17 : crossed 99999 184 17=rv17 := split_pair_row (pc:=pc) (sel:=sel) (cut:=184) (base:=7) (mid:=42) (top:=42) rf17 ranks (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) topRank bit_ok index_ok rs17 cp17x7
theorem sl17 : layerSum 99999 184 14 4=rv17 := single_layer (by decide +kernel) cr17
def ps19 : List ℕ := fastLevels 18
theorem ps19_ok : ps19=fastLevels 18 := rfl
def rf19 := lazyRow LanePilot.cache pc 540 19 (fun _=>ps19) 7
theorem rs19 (t : ℕ) : rf19 t=phi t (19-1).factorial :=
  lazyRow_spec (levels:=fun _=>ps19) LanePilot.valid ranks (by decide) ps19_ok ((by decide +kernel : 7=pc 18).trans (ranks _ (by decide))) t
def vp19x8 : ℤ := eval% sliceValues atPrime (fun q=>(rf19 (99999/(19*q)):ℤ)) 8 34
theorem cp19x8 : sliceValues atPrime (fun q=>(rf19 (99999/(19*q)):ℤ)) 8 34=vp19x8 := by decide +kernel
def rv19 : ℤ := (-(vp19x8+(0:ℤ)))
theorem cr19 : crossed 99999 184 19=rv19 := split_pair_row (pc:=pc) (sel:=sel) (cut:=184) (base:=8) (mid:=42) (top:=42) rf19 ranks (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) topRank bit_ok index_ok rs19 cp19x8
theorem sl19 : layerSum 99999 184 18 2=rv19 := single_layer (by decide +kernel) cr19
def ps23 : List ℕ := fastLevels 22
theorem ps23_ok : ps23=fastLevels 22 := rfl
def rf23 := lazyRow LanePilot.cache pc 540 23 (fun _=>ps23) 8
theorem rs23 (t : ℕ) : rf23 t=phi t (23-1).factorial :=
  lazyRow_spec (levels:=fun _=>ps23) LanePilot.valid ranks (by decide) ps23_ok ((by decide +kernel : 8=pc 22).trans (ranks _ (by decide))) t
def vp23x9 : ℤ := eval% sliceValues atPrime (fun q=>(rf23 (99999/(23*q)):ℤ)) 9 33
theorem cp23x9 : sliceValues atPrime (fun q=>(rf23 (99999/(23*q)):ℤ)) 9 33=vp23x9 := by decide +kernel
def rv23 : ℤ := (-(vp23x9+(0:ℤ)))
theorem cr23 : crossed 99999 184 23=rv23 := split_pair_row (pc:=pc) (sel:=sel) (cut:=184) (base:=9) (mid:=42) (top:=42) rf23 ranks (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) topRank bit_ok index_ok rs23 cp23x9
theorem sl23 : layerSum 99999 184 20 4=rv23 := single_layer (by decide +kernel) cr23
def ps29 : List ℕ := fastLevels 28
theorem ps29_ok : ps29=fastLevels 28 := rfl
def rf29 := lazyRow LanePilot.cache pc 540 29 (fun _=>ps29) 9
theorem rs29 (t : ℕ) : rf29 t=phi t (29-1).factorial :=
  lazyRow_spec (levels:=fun _=>ps29) LanePilot.valid ranks (by decide) ps29_ok ((by decide +kernel : 9=pc 28).trans (ranks _ (by decide))) t
def vp29x10 : ℤ := eval% sliceValues atPrime (fun q=>(rf29 (99999/(29*q)):ℤ)) 10 20
theorem cp29x10 : sliceValues atPrime (fun q=>(rf29 (99999/(29*q)):ℤ)) 10 20=vp29x10 := by decide +kernel
def rv29 : ℤ := (-(vp29x10+(12:ℤ)))
theorem cr29 : crossed 99999 184 29=rv29 := split_pair_row (pc:=pc) (sel:=sel) (cut:=118) (base:=10) (mid:=30) (top:=42) rf29 ranks (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) topRank bit_ok index_ok rs29 cp29x10
theorem sl29 : layerSum 99999 184 24 6=rv29 := single_layer (by decide +kernel) cr29
def ps31 : List ℕ := fastLevels 30
theorem ps31_ok : ps31=fastLevels 30 := rfl
def rf31 := lazyRow LanePilot.cache pc 540 31 (fun _=>ps31) 10
theorem rs31 (t : ℕ) : rf31 t=phi t (31-1).factorial :=
  lazyRow_spec (levels:=fun _=>ps31) LanePilot.valid ranks (by decide) ps31_ok ((by decide +kernel : 10=pc 30).trans (ranks _ (by decide))) t
def vp31x11 : ℤ := eval% sliceValues atPrime (fun q=>(rf31 (99999/(31*q)):ℤ)) 11 16
theorem cp31x11 : sliceValues atPrime (fun q=>(rf31 (99999/(31*q)):ℤ)) 11 16=vp31x11 := by decide +kernel
def rv31 : ℤ := (-(vp31x11+(15:ℤ)))
theorem cr31 : crossed 99999 184 31=rv31 := split_pair_row (pc:=pc) (sel:=sel) (cut:=104) (base:=11) (mid:=27) (top:=42) rf31 ranks (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) topRank bit_ok index_ok rs31 cp31x11
theorem sl31 : layerSum 99999 184 30 2=rv31 := single_layer (by decide +kernel) cr31
def ps37 : List ℕ := fastLevels 36
theorem ps37_ok : ps37=fastLevels 36 := rfl
def rf37 := lazyRow LanePilot.cache pc 540 37 (fun _=>ps37) 11
theorem rs37 (t : ℕ) : rf37 t=phi t (37-1).factorial :=
  lazyRow_spec (levels:=fun _=>ps37) LanePilot.valid ranks (by decide) ps37_ok ((by decide +kernel : 11=pc 36).trans (ranks _ (by decide))) t
def vp37x12 : ℤ := eval% sliceValues atPrime (fun q=>(rf37 (99999/(37*q)):ℤ)) 12 9
theorem cp37x12 : sliceValues atPrime (fun q=>(rf37 (99999/(37*q)):ℤ)) 12 9=vp37x12 := by decide +kernel
def rv37 : ℤ := (-(vp37x12+(21:ℤ)))
theorem cr37 : crossed 99999 184 37=rv37 := split_pair_row (pc:=pc) (sel:=sel) (cut:=73) (base:=12) (mid:=21) (top:=42) rf37 ranks (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) topRank bit_ok index_ok rs37 cp37x12
theorem sl37 : layerSum 99999 184 32 6=rv37 := single_layer (by decide +kernel) cr37
end FiroozCount.Lmo5
