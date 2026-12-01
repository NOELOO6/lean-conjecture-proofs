import Probe1Lookup
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem hProbe1h19_7_3 : clippedSum Probe1Rank atPrime 5263 7 7 7 3=150 := by decide +kernel
theorem hProbe1h19_10_3 : clippedSum Probe1Rank atPrime 5263 7 7 10 3=104 := by decide +kernel
theorem hProbe1h19_13_1 : clippedSum Probe1Rank atPrime 5263 7 7 13 1=30 := by decide +kernel
theorem hProbe1h19_10_4 : clippedSum Probe1Rank atPrime 5263 7 7 10 4=134 := clipped_join Probe1Rank atPrime 5263 7 7 10 3 1 104 30 hProbe1h19_10_3 hProbe1h19_13_1
theorem hProbe1h19_7_7 : clippedSum Probe1Rank atPrime 5263 7 7 7 7=284 := clipped_join Probe1Rank atPrime 5263 7 7 7 3 4 150 134 hProbe1h19_7_3 hProbe1h19_10_4
theorem hProbe1x19 : crossed 99999 46 19=(-189:ℤ) :=
  numerical_clipped (pc:=Probe1Rank) (atPrime:=atPrime) (X:=5263) (s:=46) (a:=7) (n:=7) (k:=7) (top:=14) (first:=52)
    Probe1Rank_ok (by decide) (fun t h hp=>index_actual t (by omega) hp) (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hProbe1h19_7_7
theorem hProbe1l19 : layerSum 99999 46 18 2=(-189:ℤ) := single_layer (by decide +kernel) hProbe1x19
end FiroozCount.Lmo5
