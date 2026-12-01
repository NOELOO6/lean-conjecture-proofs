import WheelSweep
import TriangleCounter
import DecadeTable
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.WordCert5
open Wheel30
def psBase : List ℕ := eval% fastList 30
theorem psBase_ok : psBase=fastList 30 := by decide +kernel
def sieveRows := eval% (wheelPrimes psBase).map (sweepRow 1024)
theorem sieveRows_ok : (wheelPrimes psBase).map (sweepRow 1024)=sieveRows := by decide +kernel
def flagsBase := eval% smallMask psBase
theorem flags_ok : smallMask psBase=flagsBase := by decide +kernel
end FiroozCount.WordCert5
