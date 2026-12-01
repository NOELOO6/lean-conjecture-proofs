import Lmo5Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def ps11 : List ℕ := eval% fastLevels 10
theorem ps11_ok : ps11=fastLevels 10 := by decide +kernel
def rf11 := fastRow TinyRough.cache pc 2127 11 ps11 4
theorem rs11 (t : ℕ) : rf11 t=phi t (11-1).factorial :=
  fastRow_spec TinyRough.valid ranks (by decide) ps11_ok ((by decide +kernel : 4=pc 10).trans (ranks _ (by decide))) t
def vp11x5 : ℤ := eval% sliceValues atPrime (fun q=>(rf11 (99999/(11*q)):ℤ)) 5 9
theorem cp11x5 : sliceValues atPrime (fun q=>(rf11 (99999/(11*q)):ℤ)) 5 9=vp11x5 := by decide +kernel
def rv11 : ℤ := (-vp11x5)
theorem cr11 : crossed 99999 46 11=rv11 := numerical_pair_row (pc:=pc) (sel:=sel) (base:=5) (endRank:=14) rf11 ranks (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) bit_ok index_ok rs11 cp11x5
theorem sl11 : layerSum 99999 46 8 4=rv11 := single_layer (by decide +kernel) cr11
def ps13 : List ℕ := eval% fastLevels 12
theorem ps13_ok : ps13=fastLevels 12 := by decide +kernel
def rf13 := fastRow TinyRough.cache pc 2127 13 ps13 5
theorem rs13 (t : ℕ) : rf13 t=phi t (13-1).factorial :=
  fastRow_spec TinyRough.valid ranks (by decide) ps13_ok ((by decide +kernel : 5=pc 12).trans (ranks _ (by decide))) t
def vp13x6 : ℤ := eval% sliceValues atPrime (fun q=>(rf13 (99999/(13*q)):ℤ)) 6 8
theorem cp13x6 : sliceValues atPrime (fun q=>(rf13 (99999/(13*q)):ℤ)) 6 8=vp13x6 := by decide +kernel
def rv13 : ℤ := (-vp13x6)
theorem cr13 : crossed 99999 46 13=rv13 := numerical_pair_row (pc:=pc) (sel:=sel) (base:=6) (endRank:=14) rf13 ranks (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) bit_ok index_ok rs13 cp13x6
theorem sl13 : layerSum 99999 46 12 2=rv13 := single_layer (by decide +kernel) cr13
def ps17 : List ℕ := eval% fastLevels 16
theorem ps17_ok : ps17=fastLevels 16 := by decide +kernel
def rf17 := fastRow TinyRough.cache pc 2127 17 ps17 6
theorem rs17 (t : ℕ) : rf17 t=phi t (17-1).factorial :=
  fastRow_spec TinyRough.valid ranks (by decide) ps17_ok ((by decide +kernel : 6=pc 16).trans (ranks _ (by decide))) t
def vp17x7 : ℤ := eval% sliceValues atPrime (fun q=>(rf17 (99999/(17*q)):ℤ)) 7 7
theorem cp17x7 : sliceValues atPrime (fun q=>(rf17 (99999/(17*q)):ℤ)) 7 7=vp17x7 := by decide +kernel
def rv17 : ℤ := (-vp17x7)
theorem cr17 : crossed 99999 46 17=rv17 := numerical_pair_row (pc:=pc) (sel:=sel) (base:=7) (endRank:=14) rf17 ranks (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) bit_ok index_ok rs17 cp17x7
theorem sl17 : layerSum 99999 46 14 4=rv17 := single_layer (by decide +kernel) cr17
def ps19 : List ℕ := fastLevels 18
theorem ps19_ok : ps19=fastLevels 18 := rfl
def rf19 := fastRow TinyRough.cache pc 2127 19 ps19 7
theorem rs19 (t : ℕ) : rf19 t=phi t (19-1).factorial :=
  fastRow_spec TinyRough.valid ranks (by decide) ps19_ok ((by decide +kernel : 7=pc 18).trans (ranks _ (by decide))) t
def vp19x8 : ℤ := eval% sliceValues atPrime (fun q=>(rf19 (99999/(19*q)):ℤ)) 8 6
theorem cp19x8 : sliceValues atPrime (fun q=>(rf19 (99999/(19*q)):ℤ)) 8 6=vp19x8 := by decide +kernel
def rv19 : ℤ := (-vp19x8)
theorem cr19 : crossed 99999 46 19=rv19 := numerical_pair_row (pc:=pc) (sel:=sel) (base:=8) (endRank:=14) rf19 ranks (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) bit_ok index_ok rs19 cp19x8
theorem sl19 : layerSum 99999 46 18 2=rv19 := single_layer (by decide +kernel) cr19
def ps23 : List ℕ := fastLevels 22
theorem ps23_ok : ps23=fastLevels 22 := rfl
def rf23 := fastRow TinyRough.cache pc 2127 23 ps23 8
theorem rs23 (t : ℕ) : rf23 t=phi t (23-1).factorial :=
  fastRow_spec TinyRough.valid ranks (by decide) ps23_ok ((by decide +kernel : 8=pc 22).trans (ranks _ (by decide))) t
def vp23x9 : ℤ := eval% sliceValues atPrime (fun q=>(rf23 (99999/(23*q)):ℤ)) 9 5
theorem cp23x9 : sliceValues atPrime (fun q=>(rf23 (99999/(23*q)):ℤ)) 9 5=vp23x9 := by decide +kernel
def rv23 : ℤ := (-vp23x9)
theorem cr23 : crossed 99999 46 23=rv23 := numerical_pair_row (pc:=pc) (sel:=sel) (base:=9) (endRank:=14) rf23 ranks (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) bit_ok index_ok rs23 cp23x9
theorem sl23 : layerSum 99999 46 20 4=rv23 := single_layer (by decide +kernel) cr23
def ps29 : List ℕ := fastLevels 28
theorem ps29_ok : ps29=fastLevels 28 := rfl
def rf29 := fastRow TinyRough.cache pc 2127 29 ps29 9
theorem rs29 (t : ℕ) : rf29 t=phi t (29-1).factorial :=
  fastRow_spec TinyRough.valid ranks (by decide) ps29_ok ((by decide +kernel : 9=pc 28).trans (ranks _ (by decide))) t
def vp29x10 : ℤ := eval% sliceValues atPrime (fun q=>(rf29 (99999/(29*q)):ℤ)) 10 4
theorem cp29x10 : sliceValues atPrime (fun q=>(rf29 (99999/(29*q)):ℤ)) 10 4=vp29x10 := by decide +kernel
def rv29 : ℤ := (-vp29x10)
theorem cr29 : crossed 99999 46 29=rv29 := numerical_pair_row (pc:=pc) (sel:=sel) (base:=10) (endRank:=14) rf29 ranks (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) bit_ok index_ok rs29 cp29x10
theorem sl29 : layerSum 99999 46 24 6=rv29 := single_layer (by decide +kernel) cr29
def ps31 : List ℕ := fastLevels 30
theorem ps31_ok : ps31=fastLevels 30 := rfl
def rf31 := fastRow TinyRough.cache pc 2127 31 ps31 10
theorem rs31 (t : ℕ) : rf31 t=phi t (31-1).factorial :=
  fastRow_spec TinyRough.valid ranks (by decide) ps31_ok ((by decide +kernel : 10=pc 30).trans (ranks _ (by decide))) t
def vp31x11 : ℤ := eval% sliceValues atPrime (fun q=>(rf31 (99999/(31*q)):ℤ)) 11 3
theorem cp31x11 : sliceValues atPrime (fun q=>(rf31 (99999/(31*q)):ℤ)) 11 3=vp31x11 := by decide +kernel
def rv31 : ℤ := (-vp31x11)
theorem cr31 : crossed 99999 46 31=rv31 := numerical_pair_row (pc:=pc) (sel:=sel) (base:=11) (endRank:=14) rf31 ranks (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) bit_ok index_ok rs31 cp31x11
theorem sl31 : layerSum 99999 46 30 2=rv31 := single_layer (by decide +kernel) cr31
def ps37 : List ℕ := fastLevels 36
theorem ps37_ok : ps37=fastLevels 36 := rfl
def rf37 := fastRow TinyRough.cache pc 2127 37 ps37 11
theorem rs37 (t : ℕ) : rf37 t=phi t (37-1).factorial :=
  fastRow_spec TinyRough.valid ranks (by decide) ps37_ok ((by decide +kernel : 11=pc 36).trans (ranks _ (by decide))) t
def vp37x12 : ℤ := eval% sliceValues atPrime (fun q=>(rf37 (99999/(37*q)):ℤ)) 12 2
theorem cp37x12 : sliceValues atPrime (fun q=>(rf37 (99999/(37*q)):ℤ)) 12 2=vp37x12 := by decide +kernel
def rv37 : ℤ := (-vp37x12)
theorem cr37 : crossed 99999 46 37=rv37 := numerical_pair_row (pc:=pc) (sel:=sel) (base:=12) (endRank:=14) rf37 ranks (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) bit_ok index_ok rs37 cp37x12
theorem sl37 : layerSum 99999 46 32 6=rv37 := single_layer (by decide +kernel) cr37
end FiroozCount.Lmo5
