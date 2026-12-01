import Probe1Lookup
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem hProbe1h29_9_3 : clippedSum Probe1Rank atPrime 3448 9 5 9 3=71 := by decide +kernel
theorem hProbe1h29_12_2 : clippedSum Probe1Rank atPrime 3448 9 5 12 2=37 := by decide +kernel
theorem hProbe1h29_9_5 : clippedSum Probe1Rank atPrime 3448 9 5 9 5=108 := clipped_join Probe1Rank atPrime 3448 9 5 9 3 2 71 37 hProbe1h29_9_3 hProbe1h29_12_2
theorem hProbe1x29 : crossed 99999 46 29=(-66:ℤ) :=
  numerical_clipped (pc:=Probe1Rank) (atPrime:=atPrime) (X:=3448) (s:=46) (a:=9) (n:=5) (k:=5) (top:=14) (first:=21)
    Probe1Rank_ok (by decide) (fun t h hp=>index_actual t (by omega) hp) (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hProbe1h29_9_5
theorem hProbe1l29 : layerSum 99999 46 24 6=(-66:ℤ) := single_layer (by decide +kernel) hProbe1x29
end FiroozCount.Lmo5
