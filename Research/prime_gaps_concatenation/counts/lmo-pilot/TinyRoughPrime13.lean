import RoughRanges
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.TinyRough
def ps13 : List ℕ := eval% fastList 13
theorem ps13_ok : ps13=fastList 13 := by decide +kernel
def rows13 := eval% ps13.map (rowOf 1024)
theorem rows13_ok : ps13.map (rowOf 1024)=rows13 := by decide +kernel
def mask13_0 : ℕ := eval% RoughRank.roughBits 1024 0 rows13
def table13_0 : ℕ := eval% packedWords mask13_0 0 64
theorem raw13_0 : mask13_0=RoughRank.roughBits 1024 0 rows13 := by decide +kernel
theorem pre13_0 : table13_0=packedWords mask13_0 0 64 := by decide +kernel
def slab13_0 : RoughRange 13 0 1024 0 196 := by
  apply roughSlice (j:=0) (lanes:=64) (bits:=mask13_0) (table:=table13_0) ps13_ok (by decide) (by decide) _ pre13_0 (by decide +kernel)
  rw [rows13_ok];exact raw13_0
def mask13_1 : ℕ := eval% RoughRank.roughBits 1024 1024 rows13
def table13_1 : ℕ := eval% packedWords mask13_1 0 64
theorem raw13_1 : mask13_1=RoughRank.roughBits 1024 1024 rows13 := by decide +kernel
theorem pre13_1 : table13_1=packedWords mask13_1 0 64 := by decide +kernel
def slab13_1 : RoughRange 13 1024 2048 196 393 := by
  apply roughSlice (j:=1) (lanes:=64) (bits:=mask13_1) (table:=table13_1) ps13_ok (by decide) (by decide) _ pre13_1 (by decide +kernel)
  rw [rows13_ok];exact raw13_1
def mask13_2 : ℕ := eval% RoughRank.roughBits 1024 2048 rows13
def table13_2 : ℕ := eval% packedWords mask13_2 0 64
theorem raw13_2 : mask13_2=RoughRank.roughBits 1024 2048 rows13 := by decide +kernel
theorem pre13_2 : table13_2=packedWords mask13_2 0 64 := by decide +kernel
def slab13_2 : RoughRange 13 2048 3072 393 589 := by
  apply roughSlice (j:=2) (lanes:=64) (bits:=mask13_2) (table:=table13_2) ps13_ok (by decide) (by decide) _ pre13_2 (by decide +kernel)
  rw [rows13_ok];exact raw13_2
def mask13_3 : ℕ := eval% RoughRank.roughBits 1024 3072 rows13
def table13_3 : ℕ := eval% packedWords mask13_3 0 64
theorem raw13_3 : mask13_3=RoughRank.roughBits 1024 3072 rows13 := by decide +kernel
theorem pre13_3 : table13_3=packedWords mask13_3 0 64 := by decide +kernel
def slab13_3 : RoughRange 13 3072 4096 589 786 := by
  apply roughSlice (j:=3) (lanes:=64) (bits:=mask13_3) (table:=table13_3) ps13_ok (by decide) (by decide) _ pre13_3 (by decide +kernel)
  rw [rows13_ok];exact raw13_3
def access13 : PhiAccess 13 4096 := roughAccess (joinRough (joinRough slab13_0 slab13_1) (joinRough slab13_2 slab13_3))
end FiroozCount.TinyRough
