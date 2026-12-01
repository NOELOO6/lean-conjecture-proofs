import RoughRanges
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.TinyRough
def ps17 : List ℕ := eval% fastList 17
theorem ps17_ok : ps17=fastList 17 := by decide +kernel
def rows17 := eval% ps17.map (rowOf 1024)
theorem rows17_ok : ps17.map (rowOf 1024)=rows17 := by decide +kernel
def mask17_0 : ℕ := eval% RoughRank.roughBits 1024 0 rows17
def table17_0 : ℕ := eval% packedWords mask17_0 0 64
theorem raw17_0 : mask17_0=RoughRank.roughBits 1024 0 rows17 := by decide +kernel
theorem pre17_0 : table17_0=packedWords mask17_0 0 64 := by decide +kernel
def slab17_0 : RoughRange 17 0 1024 0 184 := by
  apply roughSlice (j:=0) (lanes:=64) (bits:=mask17_0) (table:=table17_0) ps17_ok (by decide) (by decide) _ pre17_0 (by decide +kernel)
  rw [rows17_ok];exact raw17_0
def mask17_1 : ℕ := eval% RoughRank.roughBits 1024 1024 rows17
def table17_1 : ℕ := eval% packedWords mask17_1 0 64
theorem raw17_1 : mask17_1=RoughRank.roughBits 1024 1024 rows17 := by decide +kernel
theorem pre17_1 : table17_1=packedWords mask17_1 0 64 := by decide +kernel
def slab17_1 : RoughRange 17 1024 2048 184 368 := by
  apply roughSlice (j:=1) (lanes:=64) (bits:=mask17_1) (table:=table17_1) ps17_ok (by decide) (by decide) _ pre17_1 (by decide +kernel)
  rw [rows17_ok];exact raw17_1
def mask17_2 : ℕ := eval% RoughRank.roughBits 1024 2048 rows17
def table17_2 : ℕ := eval% packedWords mask17_2 0 64
theorem raw17_2 : mask17_2=RoughRank.roughBits 1024 2048 rows17 := by decide +kernel
theorem pre17_2 : table17_2=packedWords mask17_2 0 64 := by decide +kernel
def slab17_2 : RoughRange 17 2048 3072 368 553 := by
  apply roughSlice (j:=2) (lanes:=64) (bits:=mask17_2) (table:=table17_2) ps17_ok (by decide) (by decide) _ pre17_2 (by decide +kernel)
  rw [rows17_ok];exact raw17_2
def mask17_3 : ℕ := eval% RoughRank.roughBits 1024 3072 rows17
def table17_3 : ℕ := eval% packedWords mask17_3 0 64
theorem raw17_3 : mask17_3=RoughRank.roughBits 1024 3072 rows17 := by decide +kernel
theorem pre17_3 : table17_3=packedWords mask17_3 0 64 := by decide +kernel
def slab17_3 : RoughRange 17 3072 4096 553 739 := by
  apply roughSlice (j:=3) (lanes:=64) (bits:=mask17_3) (table:=table17_3) ps17_ok (by decide) (by decide) _ pre17_3 (by decide +kernel)
  rw [rows17_ok];exact raw17_3
def access17 : PhiAccess 17 4096 := roughAccess (joinRough (joinRough slab17_0 slab17_1) (joinRough slab17_2 slab17_3))
end FiroozCount.TinyRough
