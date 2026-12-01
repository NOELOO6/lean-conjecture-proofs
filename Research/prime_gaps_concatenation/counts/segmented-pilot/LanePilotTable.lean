import LanePilotAccess0
import LanePilotAccess1
import LanePilotAccess2
import SmallPilot
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.LanePilot
open Wheel30
def select : (p : ℕ)→Option (PhiAccess p 2880)
  | 7 => some access7
  | 11 => some access11
  | 13 => some access13
  | 17 => some access17
  | 19 => some access19
  | 23 => some access23
  | 29 => some access29
  | 31 => some access31
  | 37 => some access37
  | 41 => some access41
  | 43 => some access43
  | _ => none
def cache := cacheRanges select Small.cache
theorem valid : CacheSound cache := cacheRanges_sound select Small.valid
end FiroozCount.LanePilot
#print axioms FiroozCount.LanePilot.valid
