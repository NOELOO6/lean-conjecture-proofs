import RoughRanges
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.TinyRough
def ps7 : List ℕ := eval% fastList 7
theorem ps7_ok : ps7=fastList 7 := by decide +kernel
def rows7 := eval% ps7.map (rowOf 1024)
theorem rows7_ok : ps7.map (rowOf 1024)=rows7 := by decide +kernel
def mask7_0 : ℕ := eval% RoughRank.roughBits 1024 0 rows7
def table7_0 : ℕ := eval% packedWords mask7_0 0 64
theorem raw7_0 : mask7_0=RoughRank.roughBits 1024 0 rows7 := by decide +kernel
theorem pre7_0 : table7_0=packedWords mask7_0 0 64 := by decide +kernel
def slab7_0 : RoughRange 7 0 1024 0 234 := by
  apply roughSlice (j:=0) (lanes:=64) (bits:=mask7_0) (table:=table7_0) ps7_ok (by decide) (by decide) _ pre7_0 (by decide +kernel)
  rw [rows7_ok];exact raw7_0
def mask7_1 : ℕ := eval% RoughRank.roughBits 1024 1024 rows7
def table7_1 : ℕ := eval% packedWords mask7_1 0 64
theorem raw7_1 : mask7_1=RoughRank.roughBits 1024 1024 rows7 := by decide +kernel
theorem pre7_1 : table7_1=packedWords mask7_1 0 64 := by decide +kernel
def slab7_1 : RoughRange 7 1024 2048 234 468 := by
  apply roughSlice (j:=1) (lanes:=64) (bits:=mask7_1) (table:=table7_1) ps7_ok (by decide) (by decide) _ pre7_1 (by decide +kernel)
  rw [rows7_ok];exact raw7_1
def mask7_2 : ℕ := eval% RoughRank.roughBits 1024 2048 rows7
def table7_2 : ℕ := eval% packedWords mask7_2 0 64
theorem raw7_2 : mask7_2=RoughRank.roughBits 1024 2048 rows7 := by decide +kernel
theorem pre7_2 : table7_2=packedWords mask7_2 0 64 := by decide +kernel
def slab7_2 : RoughRange 7 2048 3072 468 702 := by
  apply roughSlice (j:=2) (lanes:=64) (bits:=mask7_2) (table:=table7_2) ps7_ok (by decide) (by decide) _ pre7_2 (by decide +kernel)
  rw [rows7_ok];exact raw7_2
def mask7_3 : ℕ := eval% RoughRank.roughBits 1024 3072 rows7
def table7_3 : ℕ := eval% packedWords mask7_3 0 64
theorem raw7_3 : mask7_3=RoughRank.roughBits 1024 3072 rows7 := by decide +kernel
theorem pre7_3 : table7_3=packedWords mask7_3 0 64 := by decide +kernel
def slab7_3 : RoughRange 7 3072 4096 702 936 := by
  apply roughSlice (j:=3) (lanes:=64) (bits:=mask7_3) (table:=table7_3) ps7_ok (by decide) (by decide) _ pre7_3 (by decide +kernel)
  rw [rows7_ok];exact raw7_3
def access7 : PhiAccess 7 4096 := roughAccess (joinRough (joinRough slab7_0 slab7_1) (joinRough slab7_2 slab7_3))
end FiroozCount.TinyRough
