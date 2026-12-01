import Probe1Lookup
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem hProbe1h23_8_3 : clippedSum Probe1Rank atPrime 4347 8 6 8 3=105 := by decide +kernel
theorem hProbe1h23_11_3 : clippedSum Probe1Rank atPrime 4347 8 6 11 3=77 := by decide +kernel
theorem hProbe1h23_8_6 : clippedSum Probe1Rank atPrime 4347 8 6 8 6=182 := clipped_join Probe1Rank atPrime 4347 8 6 8 3 3 105 77 hProbe1h23_8_3 hProbe1h23_11_3
theorem hProbe1x23 : crossed 99999 46 23=(-117:ℤ) :=
  numerical_clipped (pc:=Probe1Rank) (atPrime:=atPrime) (X:=4347) (s:=46) (a:=8) (n:=6) (k:=6) (top:=14) (first:=34)
    Probe1Rank_ok (by decide) (fun t h hp=>index_actual t (by omega) hp) (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hProbe1h23_8_6
theorem hProbe1l23 : layerSum 99999 46 20 4=(-117:ℤ) := single_layer (by decide +kernel) hProbe1x23
end FiroozCount.Lmo5
