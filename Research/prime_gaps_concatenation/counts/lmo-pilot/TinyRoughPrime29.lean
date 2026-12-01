import RoughRanges
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.TinyRough
def ps29 : List ℕ := eval% fastList 29
theorem ps29_ok : ps29=fastList 29 := by decide +kernel
def rows29 := eval% ps29.map (rowOf 1024)
theorem rows29_ok : ps29.map (rowOf 1024)=rows29 := by decide +kernel
def mask29_0 : ℕ := eval% RoughRank.roughBits 1024 0 rows29
def table29_0 : ℕ := eval% packedWords mask29_0 0 64
theorem raw29_0 : mask29_0=RoughRank.roughBits 1024 0 rows29 := by decide +kernel
theorem pre29_0 : table29_0=packedWords mask29_0 0 64 := by decide +kernel
def slab29_0 : RoughRange 29 0 1024 0 164 := by
  apply roughSlice (j:=0) (lanes:=64) (bits:=mask29_0) (table:=table29_0) ps29_ok (by decide) (by decide) _ pre29_0 (by decide +kernel)
  rw [rows29_ok];exact raw29_0
def mask29_1 : ℕ := eval% RoughRank.roughBits 1024 1024 rows29
def table29_1 : ℕ := eval% packedWords mask29_1 0 64
theorem raw29_1 : mask29_1=RoughRank.roughBits 1024 1024 rows29 := by decide +kernel
theorem pre29_1 : table29_1=packedWords mask29_1 0 64 := by decide +kernel
def slab29_1 : RoughRange 29 1024 2048 164 318 := by
  apply roughSlice (j:=1) (lanes:=64) (bits:=mask29_1) (table:=table29_1) ps29_ok (by decide) (by decide) _ pre29_1 (by decide +kernel)
  rw [rows29_ok];exact raw29_1
def mask29_2 : ℕ := eval% RoughRank.roughBits 1024 2048 rows29
def table29_2 : ℕ := eval% packedWords mask29_2 0 64
theorem raw29_2 : mask29_2=RoughRank.roughBits 1024 2048 rows29 := by decide +kernel
theorem pre29_2 : table29_2=packedWords mask29_2 0 64 := by decide +kernel
def slab29_2 : RoughRange 29 2048 3072 318 478 := by
  apply roughSlice (j:=2) (lanes:=64) (bits:=mask29_2) (table:=table29_2) ps29_ok (by decide) (by decide) _ pre29_2 (by decide +kernel)
  rw [rows29_ok];exact raw29_2
def mask29_3 : ℕ := eval% RoughRank.roughBits 1024 3072 rows29
def table29_3 : ℕ := eval% packedWords mask29_3 0 64
theorem raw29_3 : mask29_3=RoughRank.roughBits 1024 3072 rows29 := by decide +kernel
theorem pre29_3 : table29_3=packedWords mask29_3 0 64 := by decide +kernel
def slab29_3 : RoughRange 29 3072 4096 478 639 := by
  apply roughSlice (j:=3) (lanes:=64) (bits:=mask29_3) (table:=table29_3) ps29_ok (by decide) (by decide) _ pre29_3 (by decide +kernel)
  rw [rows29_ok];exact raw29_3
def access29 : PhiAccess 29 4096 := roughAccess (joinRough (joinRough slab29_0 slab29_1) (joinRough slab29_2 slab29_3))
end FiroozCount.TinyRough
