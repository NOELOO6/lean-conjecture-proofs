import GridExtensionTile4At0
namespace FiroozCount.GridExtension
open Wheel30
open GridBlocks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def tile4 : RoughBlock level start4 end4 11 3840 4800 :=
  ⟨localRead bits4 start4 16 1024,
    multiple_range_points (base:=1024) (lanes:=16) family bits4 start4 end4
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
      (fun i h=>g4_j0_11 i (Nat.zero_le _) h)⟩
end FiroozCount.GridExtension
