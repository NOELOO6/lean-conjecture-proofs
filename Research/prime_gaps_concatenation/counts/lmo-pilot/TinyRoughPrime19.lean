import RoughRanges
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.TinyRough
def ps19 : List ℕ := eval% fastList 19
theorem ps19_ok : ps19=fastList 19 := by decide +kernel
def rows19 := eval% ps19.map (rowOf 1024)
theorem rows19_ok : ps19.map (rowOf 1024)=rows19 := by decide +kernel
def mask19_0 : ℕ := eval% RoughRank.roughBits 1024 0 rows19
def table19_0 : ℕ := eval% packedWords mask19_0 0 64
theorem raw19_0 : mask19_0=RoughRank.roughBits 1024 0 rows19 := by decide +kernel
theorem pre19_0 : table19_0=packedWords mask19_0 0 64 := by decide +kernel
def slab19_0 : RoughRange 19 0 1024 0 174 := by
  apply roughSlice (j:=0) (lanes:=64) (bits:=mask19_0) (table:=table19_0) ps19_ok (by decide) (by decide) _ pre19_0 (by decide +kernel)
  rw [rows19_ok];exact raw19_0
def mask19_1 : ℕ := eval% RoughRank.roughBits 1024 1024 rows19
def table19_1 : ℕ := eval% packedWords mask19_1 0 64
theorem raw19_1 : mask19_1=RoughRank.roughBits 1024 1024 rows19 := by decide +kernel
theorem pre19_1 : table19_1=packedWords mask19_1 0 64 := by decide +kernel
def slab19_1 : RoughRange 19 1024 2048 174 346 := by
  apply roughSlice (j:=1) (lanes:=64) (bits:=mask19_1) (table:=table19_1) ps19_ok (by decide) (by decide) _ pre19_1 (by decide +kernel)
  rw [rows19_ok];exact raw19_1
def mask19_2 : ℕ := eval% RoughRank.roughBits 1024 2048 rows19
def table19_2 : ℕ := eval% packedWords mask19_2 0 64
theorem raw19_2 : mask19_2=RoughRank.roughBits 1024 2048 rows19 := by decide +kernel
theorem pre19_2 : table19_2=packedWords mask19_2 0 64 := by decide +kernel
def slab19_2 : RoughRange 19 2048 3072 346 522 := by
  apply roughSlice (j:=2) (lanes:=64) (bits:=mask19_2) (table:=table19_2) ps19_ok (by decide) (by decide) _ pre19_2 (by decide +kernel)
  rw [rows19_ok];exact raw19_2
def mask19_3 : ℕ := eval% RoughRank.roughBits 1024 3072 rows19
def table19_3 : ℕ := eval% packedWords mask19_3 0 64
theorem raw19_3 : mask19_3=RoughRank.roughBits 1024 3072 rows19 := by decide +kernel
theorem pre19_3 : table19_3=packedWords mask19_3 0 64 := by decide +kernel
def slab19_3 : RoughRange 19 3072 4096 522 698 := by
  apply roughSlice (j:=3) (lanes:=64) (bits:=mask19_3) (table:=table19_3) ps19_ok (by decide) (by decide) _ pre19_3 (by decide +kernel)
  rw [rows19_ok];exact raw19_3
def access19 : PhiAccess 19 4096 := roughAccess (joinRough (joinRough slab19_0 slab19_1) (joinRough slab19_2 slab19_3))
end FiroozCount.TinyRough
