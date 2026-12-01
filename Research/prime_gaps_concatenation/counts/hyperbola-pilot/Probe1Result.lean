import Probe1Part0
import Probe1Part1
import Probe1Part2
import Probe1Part3
import Probe1Part4
import Probe1Part5
import Probe1Part6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem Probe1band20_10 : layerSum 99999 46 20 10=(-183:ℤ) := layer_join 99999 46 20 4 6 (-117:ℤ) (-66:ℤ) hProbe1l23 hProbe1l29
theorem Probe1band18_12 : layerSum 99999 46 18 12=(-372:ℤ) := layer_join 99999 46 18 2 10 (-189:ℤ) (-183:ℤ) hProbe1l19 Probe1band20_10
theorem Probe1band30_8 : layerSum 99999 46 30 8=(-54:ℤ) := layer_join 99999 46 30 2 6 (-38:ℤ) (-16:ℤ) hProbe1l31 hProbe1l37
theorem Probe1band38_9 : layerSum 99999 46 38 9=(-5:ℤ) := layer_join 99999 46 38 4 5 (-5:ℤ) (0:ℤ) hProbe1l41 Probe1band42_5
theorem Probe1band30_17 : layerSum 99999 46 30 17=(-59:ℤ) := layer_join 99999 46 30 8 9 (-54:ℤ) (-5:ℤ) Probe1band30_8 Probe1band38_9
theorem Probe1band18_29 : layerSum 99999 46 18 29=(-431:ℤ) := layer_join 99999 46 18 12 17 (-372:ℤ) (-59:ℤ) Probe1band18_12 Probe1band30_17
theorem Probe1Exact : layerSum 99999 46 18 29=(-431:ℤ) := Probe1band18_29
end FiroozCount.Lmo5
#print axioms FiroozCount.Lmo5.Probe1Exact
