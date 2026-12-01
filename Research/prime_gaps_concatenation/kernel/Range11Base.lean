import TriangleCounter
import SmallCache
import DecadeTable
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def psBase : List ℕ := eval% fastList 4641
theorem psBase_ok : psBase=fastList 4641 := by decide +kernel
def sieveRows := eval% psBase.map (rowOf 8192)
theorem sieveRows_ok : psBase.map (rowOf 8192)=sieveRows := by decide +kernel
def flagsBase : ℕ := eval% flags psBase
theorem flags_ok : flags psBase=flagsBase := by decide +kernel
end FiroozCount.R11
