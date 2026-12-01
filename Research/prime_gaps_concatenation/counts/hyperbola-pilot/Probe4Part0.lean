import Probe4Lookup
import Probe4Prime19Page0
import Probe4Prime19Page1
import Probe4Prime19Page2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem hProbe4h19_7_6 : clippedSum Probe4Rank atPrime 5263 7 35 7 6=400 := clipped_join Probe4Rank atPrime 5263 7 35 7 3 3 234 166 hProbe4h19_7_3 hProbe4h19_10_3
theorem hProbe4h19_16_4 : clippedSum Probe4Rank atPrime 5263 7 35 16 4=122 := clipped_join Probe4Rank atPrime 5263 7 35 16 3 1 94 28 hProbe4h19_16_3 hProbe4h19_19_1
theorem hProbe4h19_13_7 : clippedSum Probe4Rank atPrime 5263 7 35 13 7=248 := clipped_join Probe4Rank atPrime 5263 7 35 13 3 4 126 122 hProbe4h19_13_3 hProbe4h19_16_4
theorem hProbe4h19_7_13 : clippedSum Probe4Rank atPrime 5263 7 35 7 13=648 := clipped_join Probe4Rank atPrime 5263 7 35 7 6 7 400 248 hProbe4h19_7_6 hProbe4h19_13_7
theorem hProbe4x19 : crossed 99999 184 19=(-461:ℤ) :=
  numerical_clipped (pc:=Probe4Rank) (atPrime:=atPrime) (X:=5263) (s:=72) (a:=7) (n:=35) (k:=13) (top:=42) (first:=52)
    Probe4Rank_ok (by decide) (fun t h hp=>index_actual t (by omega) hp) (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hProbe4h19_7_13
theorem hProbe4l19 : layerSum 99999 184 18 2=(-461:ℤ) := single_layer (by decide +kernel) hProbe4x19
end FiroozCount.Lmo5
