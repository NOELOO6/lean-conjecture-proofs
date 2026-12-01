import Probe4Lookup
import Probe4Prime23Page0
import Probe4Prime23Page1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem hProbe4h23_8_6 : clippedSum Probe4Rank atPrime 4347 8 34 8 6=292 := clipped_join Probe4Rank atPrime 4347 8 34 8 3 3 174 118 hProbe4h23_8_3 hProbe4h23_11_3
theorem hProbe4h23_14_4 : clippedSum Probe4Rank atPrime 4347 8 34 14 4=110 := clipped_join Probe4Rank atPrime 4347 8 34 14 3 1 86 24 hProbe4h23_14_3 hProbe4h23_17_1
theorem hProbe4h23_8_10 : clippedSum Probe4Rank atPrime 4347 8 34 8 10=402 := clipped_join Probe4Rank atPrime 4347 8 34 8 6 4 292 110 hProbe4h23_8_6 hProbe4h23_14_4
theorem hProbe4x23 : crossed 99999 184 23=(-301:ℤ) :=
  numerical_clipped (pc:=Probe4Rank) (atPrime:=atPrime) (X:=4347) (s:=65) (a:=8) (n:=34) (k:=10) (top:=42) (first:=34)
    Probe4Rank_ok (by decide) (fun t h hp=>index_actual t (by omega) hp) (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hProbe4h23_8_10
theorem hProbe4l23 : layerSum 99999 184 20 4=(-301:ℤ) := single_layer (by decide +kernel) hProbe4x23
end FiroozCount.Lmo5
