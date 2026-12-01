import Probe4Part0
import Probe4Part1
import Probe4Part2
import Probe4Part3
import Probe4Part4
import Probe4Part5
import Probe4Part6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem Probe4band20_10 : layerSum 99999 184 20 10=(-471:ℤ) := layer_join 99999 184 20 4 6 (-301:ℤ) (-170:ℤ) hProbe4l23 hProbe4l29
theorem Probe4band18_12 : layerSum 99999 184 18 12=(-932:ℤ) := layer_join 99999 184 18 2 10 (-461:ℤ) (-471:ℤ) hProbe4l19 Probe4band20_10
theorem Probe4band30_8 : layerSum 99999 184 30 8=(-176:ℤ) := layer_join 99999 184 30 2 6 (-114:ℤ) (-62:ℤ) hProbe4l31 hProbe4l37
theorem Probe4band38_9 : layerSum 99999 184 38 9=(-70:ℤ) := layer_join 99999 184 38 4 5 (-39:ℤ) (-31:ℤ) hProbe4l41 Probe4band42_5
theorem Probe4band30_17 : layerSum 99999 184 30 17=(-246:ℤ) := layer_join 99999 184 30 8 9 (-176:ℤ) (-70:ℤ) Probe4band30_8 Probe4band38_9
theorem Probe4band18_29 : layerSum 99999 184 18 29=(-1178:ℤ) := layer_join 99999 184 18 12 17 (-932:ℤ) (-246:ℤ) Probe4band18_12 Probe4band30_17
theorem Probe4Exact : layerSum 99999 184 18 29=(-1178:ℤ) := Probe4band18_29
end FiroozCount.Lmo5
#print axioms FiroozCount.Lmo5.Probe4Exact
