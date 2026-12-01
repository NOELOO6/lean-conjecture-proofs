import GridBlocksRange0At0
namespace FiroozCount.GridBlocks
open Wheel30
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def reverseWords : Array ℕ := #[0xb0000000a00000000000000090000000000000000000000080000000700000000000000000000000600000000000000050000000400000000000000030000000200000000000000010000000000000000000000000000]
def index (p : ℕ) := readField (reverseWords[p/64]?.getD 0) (16*(p%64)) 16
def cache := blockCache b0_3 index (fun _ _=>none)
theorem valid : CacheSound cache := block_cache_sound b0_3 index (by intro i;simp [start0,counts,readField]) (by intro p x v hp h; cases h)
theorem sample : phi 2879 (43:ℕ).factorial=409 := (valid 43 2879 409 (by decide) (by decide +kernel)).symm
example : phi 960 (7:ℕ).factorial=219 := (valid 7 960 219 (by decide) (by decide +kernel)).symm
end FiroozCount.GridBlocks
#print axioms FiroozCount.GridBlocks.valid
