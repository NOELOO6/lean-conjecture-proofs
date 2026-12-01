import RoughRanges
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.TinyRough
def ps11 : List ℕ := eval% fastList 11
theorem ps11_ok : ps11=fastList 11 := by decide +kernel
def rows11 := eval% ps11.map (rowOf 1024)
theorem rows11_ok : ps11.map (rowOf 1024)=rows11 := by decide +kernel
def mask11_0 : ℕ := eval% RoughRank.roughBits 1024 0 rows11
def table11_0 : ℕ := eval% packedWords mask11_0 0 64
theorem raw11_0 : mask11_0=RoughRank.roughBits 1024 0 rows11 := by decide +kernel
theorem pre11_0 : table11_0=packedWords mask11_0 0 64 := by decide +kernel
def slab11_0 : RoughRange 11 0 1024 0 213 := by
  apply roughSlice (j:=0) (lanes:=64) (bits:=mask11_0) (table:=table11_0) ps11_ok (by decide) (by decide) _ pre11_0 (by decide +kernel)
  rw [rows11_ok];exact raw11_0
def mask11_1 : ℕ := eval% RoughRank.roughBits 1024 1024 rows11
def table11_1 : ℕ := eval% packedWords mask11_1 0 64
theorem raw11_1 : mask11_1=RoughRank.roughBits 1024 1024 rows11 := by decide +kernel
theorem pre11_1 : table11_1=packedWords mask11_1 0 64 := by decide +kernel
def slab11_1 : RoughRange 11 1024 2048 213 426 := by
  apply roughSlice (j:=1) (lanes:=64) (bits:=mask11_1) (table:=table11_1) ps11_ok (by decide) (by decide) _ pre11_1 (by decide +kernel)
  rw [rows11_ok];exact raw11_1
def mask11_2 : ℕ := eval% RoughRank.roughBits 1024 2048 rows11
def table11_2 : ℕ := eval% packedWords mask11_2 0 64
theorem raw11_2 : mask11_2=RoughRank.roughBits 1024 2048 rows11 := by decide +kernel
theorem pre11_2 : table11_2=packedWords mask11_2 0 64 := by decide +kernel
def slab11_2 : RoughRange 11 2048 3072 426 638 := by
  apply roughSlice (j:=2) (lanes:=64) (bits:=mask11_2) (table:=table11_2) ps11_ok (by decide) (by decide) _ pre11_2 (by decide +kernel)
  rw [rows11_ok];exact raw11_2
def mask11_3 : ℕ := eval% RoughRank.roughBits 1024 3072 rows11
def table11_3 : ℕ := eval% packedWords mask11_3 0 64
theorem raw11_3 : mask11_3=RoughRank.roughBits 1024 3072 rows11 := by decide +kernel
theorem pre11_3 : table11_3=packedWords mask11_3 0 64 := by decide +kernel
def slab11_3 : RoughRange 11 3072 4096 638 852 := by
  apply roughSlice (j:=3) (lanes:=64) (bits:=mask11_3) (table:=table11_3) ps11_ok (by decide) (by decide) _ pre11_3 (by decide +kernel)
  rw [rows11_ok];exact raw11_3
def access11 : PhiAccess 11 4096 := roughAccess (joinRough (joinRough slab11_0 slab11_1) (joinRough slab11_2 slab11_3))
end FiroozCount.TinyRough
