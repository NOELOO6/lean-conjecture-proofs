import TinyRoughPrime7
import TinyRoughPrime11
import TinyRoughPrime13
import TinyRoughPrime17
import TinyRoughPrime19
import TinyRoughPrime23
import TinyRoughPrime29
import TinyRoughPrime31
import SmallPilot
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.TinyRough
def select : (p : ℕ)→Option (PhiAccess p 4096)
  | 7 => some access7
  | 11 => some access11
  | 13 => some access13
  | 17 => some access17
  | 19 => some access19
  | 23 => some access23
  | 29 => some access29
  | 31 => some access31
  | _ => none
def cache := cacheRanges select Small.cache
theorem valid : CacheSound cache := cacheRanges_sound select Small.valid
end FiroozCount.TinyRough
#print axioms FiroozCount.TinyRough.valid
