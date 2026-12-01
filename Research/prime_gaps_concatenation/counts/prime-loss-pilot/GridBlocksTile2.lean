import GridBlocksTile2At0
namespace FiroozCount.GridBlocks
open Wheel30
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def tile2 : RoughBlock level start2 end2 11 1920 2880 :=
  ⟨localRead bits2 start2 16 512,
    multiple_range_points (base:=512) (lanes:=16) family bits2 start2 end2
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
      (fun i h=>g2_j0_11 i (Nat.zero_le _) h)⟩
end FiroozCount.GridBlocks
