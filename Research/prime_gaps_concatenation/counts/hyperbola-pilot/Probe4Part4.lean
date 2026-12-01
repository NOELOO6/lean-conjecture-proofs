import Probe4Lookup
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem hProbe4h37_11_3 : heightSum smallRank atPrime 2702 11 11 3=24 := by decide +kernel
theorem hProbe4h37_14_1 : heightSum smallRank atPrime 2702 11 14 1=5 := by decide +kernel
theorem hProbe4h37_11_4 : heightSum smallRank atPrime 2702 11 11 4=29 := height_join smallRank atPrime 2702 11 11 3 1 24 5 hProbe4h37_11_3 hProbe4h37_14_1
theorem hProbe4x37 : crossed 99999 184 37=(-62:ℤ) :=
  numerical_hyperbola (pc:=smallRank) (atPrime:=atPrime) (X:=2702) (s:=51) (a:=11) (n:=31) (k:=4) (top:=42) (first:=10)
    (fun t h=>small_rank_ok t (by omega)) (fun t h hp=>index_actual t (by omega) hp) (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hProbe4h37_11_4
theorem hProbe4l37 : layerSum 99999 184 32 6=(-62:ℤ) := single_layer (by decide +kernel) hProbe4x37
end FiroozCount.Lmo5
