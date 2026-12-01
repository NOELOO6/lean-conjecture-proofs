import FlatGlobal
import DecadeTable
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def psBase : List ℕ := eval% fastList 2154
theorem psBase_ok : psBase=fastList 2154 := by decide +kernel
def sieveRows := eval% psBase.map (rowOf 8192)
theorem sieveRows_ok : psBase.map (rowOf 8192) = sieveRows := by decide +kernel
def smallFlags : ℕ := eval% flags psBase
theorem smallFlags_ok : flags psBase=smallFlags := by decide +kernel
end FiroozCount.Flat10
