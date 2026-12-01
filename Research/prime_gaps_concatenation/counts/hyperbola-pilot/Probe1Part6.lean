import Probe1Lookup
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem hProbe1h43_13_1 : clippedSum Probe1Rank atPrime 2325 13 1 13 1=4 := by decide +kernel
theorem hProbe1x43 : crossed 99999 46 43=(0:ℤ) :=
  numerical_clipped (pc:=Probe1Rank) (atPrime:=atPrime) (X:=2325) (s:=46) (a:=13) (n:=1) (k:=1) (top:=14) (first:=3)
    Probe1Rank_ok (by decide) (fun t h hp=>index_actual t (by omega) hp) (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hProbe1h43_13_1
theorem hProbe1l43 : layerSum 99999 46 42 2=(0:ℤ) := single_layer (by decide +kernel) hProbe1x43
theorem Probe1Empty : layerSum 99999 46 44 3=0 := none_layers (by decide +kernel)
theorem Probe1band42_5 : layerSum 99999 46 42 5=(0:ℤ) := layer_join 99999 46 42 2 3 (0:ℤ) (0:ℤ) hProbe1l43 Probe1Empty
end FiroozCount.Lmo5
