import Lmo5Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def ps41 : List ℕ := fastLevels 40
theorem ps41_ok : ps41=fastLevels 40 := rfl
def rf41 := lazyRow LanePilot.cache pc 540 41 (fun _=>ps41) 12
theorem rs41 (t : ℕ) : rf41 t=phi t (41-1).factorial :=
  lazyRow_spec (levels:=fun _=>ps41) LanePilot.valid ranks (by decide) ps41_ok ((by decide +kernel : 12=pc 40).trans (ranks _ (by decide))) t
def vp41x13 : ℤ := eval% sliceValues atPrime (fun q=>(rf41 (99999/(41*q)):ℤ)) 13 4
theorem cp41x13 : sliceValues atPrime (fun q=>(rf41 (99999/(41*q)):ℤ)) 13 4=vp41x13 := by decide +kernel
def rv41 : ℤ := (-(vp41x13+(25:ℤ)))
theorem cr41 : crossed 99999 184 41=rv41 := split_pair_row (pc:=pc) (sel:=sel) (cut:=59) (base:=13) (mid:=17) (top:=42) rf41 ranks (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) topRank bit_ok index_ok rs41 cp41x13
theorem sl41 : layerSum 99999 184 38 4=rv41 := single_layer (by decide +kernel) cr41
def ps43 : List ℕ := fastLevels 42
theorem ps43_ok : ps43=fastLevels 42 := rfl
def rf43 := lazyRow LanePilot.cache pc 540 43 (fun _=>ps43) 13
theorem rs43 (t : ℕ) : rf43 t=phi t (43-1).factorial :=
  lazyRow_spec (levels:=fun _=>ps43) LanePilot.valid ranks (by decide) ps43_ok ((by decide +kernel : 13=pc 42).trans (ranks _ (by decide))) t
def vp43x14 : ℤ := eval% sliceValues atPrime (fun q=>(rf43 (99999/(43*q)):ℤ)) 14 2
theorem cp43x14 : sliceValues atPrime (fun q=>(rf43 (99999/(43*q)):ℤ)) 14 2=vp43x14 := by decide +kernel
def rv43 : ℤ := (-(vp43x14+(26:ℤ)))
theorem cr43 : crossed 99999 184 43=rv43 := split_pair_row (pc:=pc) (sel:=sel) (cut:=54) (base:=14) (mid:=16) (top:=42) rf43 ranks (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) topRank bit_ok index_ok rs43 cp43x14
theorem sl43 : layerSum 99999 184 42 2=rv43 := single_layer (by decide +kernel) cr43
end FiroozCount.Lmo5
