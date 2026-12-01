import Probe4Lookup
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem hProbe4h41_12_3 : heightSum smallRank atPrime 2439 12 12 3=12 := by decide +kernel
theorem hProbe4x41 : crossed 99999 184 41=(-39:ℤ) :=
  numerical_hyperbola (pc:=smallRank) (atPrime:=atPrime) (X:=2439) (s:=49) (a:=12) (n:=30) (k:=3) (top:=42) (first:=5)
    (fun t h=>small_rank_ok t (by omega)) (fun t h hp=>index_actual t (by omega) hp) (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hProbe4h41_12_3
theorem hProbe4l41 : layerSum 99999 184 38 4=(-39:ℤ) := single_layer (by decide +kernel) hProbe4x41
end FiroozCount.Lmo5
