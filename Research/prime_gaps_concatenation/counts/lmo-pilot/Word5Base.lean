import TriangleCounter
import SmallPilot
import DecadeTable
import PackedRange
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.WordCert5
def psBase : List ℕ := eval% fastList 50
theorem psBase_ok : psBase=fastList 50 := by decide +kernel
def sieveRows := eval% psBase.map (rowOf 512)
theorem sieveRows_ok : psBase.map (rowOf 512)=sieveRows := by decide +kernel
def flagsBase : ℕ := eval% flags psBase
theorem flags_ok : flags psBase=flagsBase := by decide +kernel
end FiroozCount.WordCert5
