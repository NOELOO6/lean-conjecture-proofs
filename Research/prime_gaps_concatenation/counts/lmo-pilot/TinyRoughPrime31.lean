import RoughRanges
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.TinyRough
def ps31 : List ℕ := eval% fastList 31
theorem ps31_ok : ps31=fastList 31 := by decide +kernel
def rows31 := eval% ps31.map (rowOf 1024)
theorem rows31_ok : ps31.map (rowOf 1024)=rows31 := by decide +kernel
def mask31_0 : ℕ := eval% RoughRank.roughBits 1024 0 rows31
def table31_0 : ℕ := eval% packedWords mask31_0 0 64
theorem raw31_0 : mask31_0=RoughRank.roughBits 1024 0 rows31 := by decide +kernel
theorem pre31_0 : table31_0=packedWords mask31_0 0 64 := by decide +kernel
def slab31_0 : RoughRange 31 0 1024 0 162 := by
  apply roughSlice (j:=0) (lanes:=64) (bits:=mask31_0) (table:=table31_0) ps31_ok (by decide) (by decide) _ pre31_0 (by decide +kernel)
  rw [rows31_ok];exact raw31_0
def mask31_1 : ℕ := eval% RoughRank.roughBits 1024 1024 rows31
def table31_1 : ℕ := eval% packedWords mask31_1 0 64
theorem raw31_1 : mask31_1=RoughRank.roughBits 1024 1024 rows31 := by decide +kernel
theorem pre31_1 : table31_1=packedWords mask31_1 0 64 := by decide +kernel
def slab31_1 : RoughRange 31 1024 2048 162 309 := by
  apply roughSlice (j:=1) (lanes:=64) (bits:=mask31_1) (table:=table31_1) ps31_ok (by decide) (by decide) _ pre31_1 (by decide +kernel)
  rw [rows31_ok];exact raw31_1
def mask31_2 : ℕ := eval% RoughRank.roughBits 1024 2048 rows31
def table31_2 : ℕ := eval% packedWords mask31_2 0 64
theorem raw31_2 : mask31_2=RoughRank.roughBits 1024 2048 rows31 := by decide +kernel
theorem pre31_2 : table31_2=packedWords mask31_2 0 64 := by decide +kernel
def slab31_2 : RoughRange 31 2048 3072 309 462 := by
  apply roughSlice (j:=2) (lanes:=64) (bits:=mask31_2) (table:=table31_2) ps31_ok (by decide) (by decide) _ pre31_2 (by decide +kernel)
  rw [rows31_ok];exact raw31_2
def mask31_3 : ℕ := eval% RoughRank.roughBits 1024 3072 rows31
def table31_3 : ℕ := eval% packedWords mask31_3 0 64
theorem raw31_3 : mask31_3=RoughRank.roughBits 1024 3072 rows31 := by decide +kernel
theorem pre31_3 : table31_3=packedWords mask31_3 0 64 := by decide +kernel
def slab31_3 : RoughRange 31 3072 4096 462 616 := by
  apply roughSlice (j:=3) (lanes:=64) (bits:=mask31_3) (table:=table31_3) ps31_ok (by decide) (by decide) _ pre31_3 (by decide +kernel)
  rw [rows31_ok];exact raw31_3
def access31 : PhiAccess 31 4096 := roughAccess (joinRough (joinRough slab31_0 slab31_1) (joinRough slab31_2 slab31_3))
end FiroozCount.TinyRough
