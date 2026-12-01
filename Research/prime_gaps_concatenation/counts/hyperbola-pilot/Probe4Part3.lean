import Probe4Lookup
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem hProbe4h31_10_3 : heightSum smallRank atPrime 3225 10 10 3=41 := by decide +kernel
theorem hProbe4h31_13_3 : heightSum smallRank atPrime 3225 10 13 3=27 := by decide +kernel
theorem hProbe4h31_10_6 : heightSum smallRank atPrime 3225 10 10 6=68 := height_join smallRank atPrime 3225 10 10 3 3 41 27 hProbe4h31_10_3 hProbe4h31_13_3
theorem hProbe4x31 : crossed 99999 184 31=(-114:ℤ) :=
  numerical_hyperbola (pc:=smallRank) (atPrime:=atPrime) (X:=3225) (s:=56) (a:=10) (n:=32) (k:=6) (top:=42) (first:=17)
    (fun t h=>small_rank_ok t (by omega)) (fun t h hp=>index_actual t (by omega) hp) (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hProbe4h31_10_6
theorem hProbe4l31 : layerSum 99999 184 30 2=(-114:ℤ) := single_layer (by decide +kernel) hProbe4x31
end FiroozCount.Lmo5
