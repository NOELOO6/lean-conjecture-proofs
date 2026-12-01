import GridBlocksTile1At0
namespace FiroozCount.GridBlocks
open Wheel30
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def tile1 : RoughBlock level start1 end1 11 960 1920 :=
  ⟨localRead bits1 start1 16 256,
    multiple_range_points (base:=256) (lanes:=16) family bits1 start1 end1
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
      (fun i h=>g1_j0_11 i (Nat.zero_le _) h)⟩
end FiroozCount.GridBlocks
