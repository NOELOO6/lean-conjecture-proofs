import RoughTable
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Small
def ps11 : List ℕ := [11, 7, 5, 3, 2]
def bits11 : ℕ := eval% RoughRank.roughBits 256 0 (ps11.map (rowOf 256))
def table11 : ℕ := eval% bytePrefixes bits11 0 32
def row11 : RoughRow 11 256 :=
  ⟨bits11,table11,roughTableEntry (bytes:=32) (ps:=ps11) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def ps13 : List ℕ := [13, 11, 7, 5, 3, 2]
def bits13 : ℕ := eval% RoughRank.roughBits 256 0 (ps13.map (rowOf 256))
def table13 : ℕ := eval% bytePrefixes bits13 0 32
def row13 : RoughRow 13 256 :=
  ⟨bits13,table13,roughTableEntry (bytes:=32) (ps:=ps13) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide) (by decide)⟩
def get : (p : ℕ) → Option (RoughRow p 256)
  | 11 => some row11
  | 13 => some row13
  | _ => none
def cache := localCache get
theorem valid : CacheSound cache := localCache_sound get
end FiroozCount.Small
#print axioms FiroozCount.Small.valid
