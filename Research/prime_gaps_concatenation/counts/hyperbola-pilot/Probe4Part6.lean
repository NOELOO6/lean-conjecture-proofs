import Probe4Lookup
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem hProbe4h43_13_2 : heightSum smallRank atPrime 2325 13 13 2=5 := by decide +kernel
theorem hProbe4x43 : crossed 99999 184 43=(-31:ℤ) :=
  numerical_hyperbola (pc:=smallRank) (atPrime:=atPrime) (X:=2325) (s:=48) (a:=13) (n:=29) (k:=2) (top:=42) (first:=3)
    (fun t h=>small_rank_ok t (by omega)) (fun t h hp=>index_actual t (by omega) hp) (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hProbe4h43_13_2
theorem hProbe4l43 : layerSum 99999 184 42 2=(-31:ℤ) := single_layer (by decide +kernel) hProbe4x43
theorem Probe4Empty : layerSum 99999 184 44 3=0 := none_layers (by decide +kernel)
theorem Probe4band42_5 : layerSum 99999 184 42 5=(-31:ℤ) := layer_join 99999 184 42 2 3 (-31:ℤ) (0:ℤ) hProbe4l43 Probe4Empty
end FiroozCount.Lmo5
