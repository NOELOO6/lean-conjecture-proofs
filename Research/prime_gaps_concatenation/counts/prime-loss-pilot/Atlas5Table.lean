import FixedWheel
import TraceAccess
import GridBlocksTable
import SparseExampleTable
import Wheel13
namespace FiroozCount.Atlas5
def wheel17 := nextRough W13.value 17
theorem wheel17_ok (t : ℕ) : wheel17 t=phi t (17:ℕ).factorial :=
  nextRough_ok (q:=13) W13.value_spec (by decide) (by decide) (by decide +kernel) t
def cache := cascadeCache GridBlocks.cache (cascadeCache SparseExample.cache (extendedWheel wheel17))
theorem valid : CacheSound cache := cascade_sound GridBlocks.valid (cascade_sound SparseExample.valid (extended_wheel_ok wheel17_ok))
end FiroozCount.Atlas5
#print axioms FiroozCount.Atlas5.valid
