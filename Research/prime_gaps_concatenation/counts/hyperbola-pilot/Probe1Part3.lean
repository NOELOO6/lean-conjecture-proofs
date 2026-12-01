import Probe1Lookup
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem hProbe1h31_10_3 : clippedSum Probe1Rank atPrime 3225 10 4 10 3=53 := by decide +kernel
theorem hProbe1h31_13_1 : clippedSum Probe1Rank atPrime 3225 10 4 13 1=15 := by decide +kernel
theorem hProbe1h31_10_4 : clippedSum Probe1Rank atPrime 3225 10 4 10 4=68 := clipped_join Probe1Rank atPrime 3225 10 4 10 3 1 53 15 hProbe1h31_10_3 hProbe1h31_13_1
theorem hProbe1x31 : crossed 99999 46 31=(-38:ℤ) :=
  numerical_clipped (pc:=Probe1Rank) (atPrime:=atPrime) (X:=3225) (s:=46) (a:=10) (n:=4) (k:=4) (top:=14) (first:=17)
    Probe1Rank_ok (by decide) (fun t h hp=>index_actual t (by omega) hp) (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hProbe1h31_10_4
theorem hProbe1l31 : layerSum 99999 46 30 2=(-38:ℤ) := single_layer (by decide +kernel) hProbe1x31
end FiroozCount.Lmo5
