import RoughRanges
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.TinyRough
def ps23 : List ℕ := eval% fastList 23
theorem ps23_ok : ps23=fastList 23 := by decide +kernel
def rows23 := eval% ps23.map (rowOf 1024)
theorem rows23_ok : ps23.map (rowOf 1024)=rows23 := by decide +kernel
def mask23_0 : ℕ := eval% RoughRank.roughBits 1024 0 rows23
def table23_0 : ℕ := eval% packedWords mask23_0 0 64
theorem raw23_0 : mask23_0=RoughRank.roughBits 1024 0 rows23 := by decide +kernel
theorem pre23_0 : table23_0=packedWords mask23_0 0 64 := by decide +kernel
def slab23_0 : RoughRange 23 0 1024 0 167 := by
  apply roughSlice (j:=0) (lanes:=64) (bits:=mask23_0) (table:=table23_0) ps23_ok (by decide) (by decide) _ pre23_0 (by decide +kernel)
  rw [rows23_ok];exact raw23_0
def mask23_1 : ℕ := eval% RoughRank.roughBits 1024 1024 rows23
def table23_1 : ℕ := eval% packedWords mask23_1 0 64
theorem raw23_1 : mask23_1=RoughRank.roughBits 1024 1024 rows23 := by decide +kernel
theorem pre23_1 : table23_1=packedWords mask23_1 0 64 := by decide +kernel
def slab23_1 : RoughRange 23 1024 2048 167 329 := by
  apply roughSlice (j:=1) (lanes:=64) (bits:=mask23_1) (table:=table23_1) ps23_ok (by decide) (by decide) _ pre23_1 (by decide +kernel)
  rw [rows23_ok];exact raw23_1
def mask23_2 : ℕ := eval% RoughRank.roughBits 1024 2048 rows23
def table23_2 : ℕ := eval% packedWords mask23_2 0 64
theorem raw23_2 : mask23_2=RoughRank.roughBits 1024 2048 rows23 := by decide +kernel
theorem pre23_2 : table23_2=packedWords mask23_2 0 64 := by decide +kernel
def slab23_2 : RoughRange 23 2048 3072 329 497 := by
  apply roughSlice (j:=2) (lanes:=64) (bits:=mask23_2) (table:=table23_2) ps23_ok (by decide) (by decide) _ pre23_2 (by decide +kernel)
  rw [rows23_ok];exact raw23_2
def mask23_3 : ℕ := eval% RoughRank.roughBits 1024 3072 rows23
def table23_3 : ℕ := eval% packedWords mask23_3 0 64
theorem raw23_3 : mask23_3=RoughRank.roughBits 1024 3072 rows23 := by decide +kernel
theorem pre23_3 : table23_3=packedWords mask23_3 0 64 := by decide +kernel
def slab23_3 : RoughRange 23 3072 4096 497 665 := by
  apply roughSlice (j:=3) (lanes:=64) (bits:=mask23_3) (table:=table23_3) ps23_ok (by decide) (by decide) _ pre23_3 (by decide +kernel)
  rw [rows23_ok];exact raw23_3
def access23 : PhiAccess 23 4096 := roughAccess (joinRough (joinRough slab23_0 slab23_1) (joinRough slab23_2 slab23_3))
end FiroozCount.TinyRough
