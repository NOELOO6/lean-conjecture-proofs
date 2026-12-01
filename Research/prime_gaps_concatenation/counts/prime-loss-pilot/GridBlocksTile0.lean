import GridBlocksTile0At0
namespace FiroozCount.GridBlocks
open Wheel30
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def tile0 : RoughBlock level start0 end0 11 0 960 :=
  ⟨localRead bits0 start0 16 0,
    multiple_range_points (base:=0) (lanes:=16) family bits0 start0 end0
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
      (fun i h=>g0_j0_11 i (Nat.zero_le _) h)⟩
end FiroozCount.GridBlocks
