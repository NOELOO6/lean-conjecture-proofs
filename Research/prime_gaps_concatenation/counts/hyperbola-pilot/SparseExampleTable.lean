import SparseExampleAccess11
import SparseExampleAccess23
import SparseExampleAccess43
import LanePilotTable
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SparseExample
open Wheel30
def select : (a : ℕ)→Option (CappedPhi a)
  | 11 => some access11
  | 23 => some access23
  | 43 => some access43
  | _ => none
def cache := extraRough select LanePilot.cache
theorem valid : CacheSound cache := extraRough_ok select LanePilot.valid
end FiroozCount.SparseExample
#print axioms FiroozCount.SparseExample.valid
