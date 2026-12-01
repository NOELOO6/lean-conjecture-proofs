import FlatGlobal
import DecadeTable
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat9
def psBase : List ℕ := eval% fastList 999
theorem psBase_ok : psBase=fastList 999 := by decide +kernel
def sieveRows := eval% psBase.map (rowOf 8192)
theorem sieveRows_ok : psBase.map (rowOf 8192) = sieveRows := by decide +kernel
def smallFlags : ℕ := eval% flags psBase
theorem smallFlags_ok : flags psBase=smallFlags := by decide +kernel
end FiroozCount.Flat9
