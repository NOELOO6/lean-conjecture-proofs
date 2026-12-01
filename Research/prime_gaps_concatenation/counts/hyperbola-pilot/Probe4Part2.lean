import Probe4Lookup
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem hProbe4h29_9_3 : heightSum smallRank atPrime 3448 9 9 3=56 := by decide +kernel
theorem hProbe4h29_12_3 : heightSum smallRank atPrime 3448 9 12 3=39 := by decide +kernel
theorem hProbe4h29_15_1 : heightSum smallRank atPrime 3448 9 15 1=9 := by decide +kernel
theorem hProbe4h29_12_4 : heightSum smallRank atPrime 3448 9 12 4=48 := height_join smallRank atPrime 3448 9 12 3 1 39 9 hProbe4h29_12_3 hProbe4h29_15_1
theorem hProbe4h29_9_7 : heightSum smallRank atPrime 3448 9 9 7=104 := height_join smallRank atPrime 3448 9 9 3 4 56 48 hProbe4h29_9_3 hProbe4h29_12_4
theorem hProbe4x29 : crossed 99999 184 29=(-170:ℤ) :=
  numerical_hyperbola (pc:=smallRank) (atPrime:=atPrime) (X:=3448) (s:=58) (a:=9) (n:=33) (k:=7) (top:=42) (first:=21)
    (fun t h=>small_rank_ok t (by omega)) (fun t h hp=>index_actual t (by omega) hp) (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hProbe4h29_9_7
theorem hProbe4l29 : layerSum 99999 184 24 6=(-170:ℤ) := single_layer (by decide +kernel) hProbe4x29
end FiroozCount.Lmo5
