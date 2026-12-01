import GridExtensionTile3At0
namespace FiroozCount.GridExtension
open Wheel30
open GridBlocks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def tile3 : RoughBlock level start3 end3 11 2880 3840 :=
  ⟨localRead bits3 start3 16 768,
    multiple_range_points (base:=768) (lanes:=16) family bits3 start3 end3
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
      (fun i h=>g3_j0_11 i (Nat.zero_le _) h)⟩
end FiroozCount.GridExtension
