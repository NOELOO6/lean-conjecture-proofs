import Probe1Lookup
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem hProbe1h37_11_3 : clippedSum Probe1Rank atPrime 2702 11 3 11 3=33 := by decide +kernel
theorem hProbe1x37 : crossed 99999 46 37=(-16:ℤ) :=
  numerical_clipped (pc:=Probe1Rank) (atPrime:=atPrime) (X:=2702) (s:=46) (a:=11) (n:=3) (k:=3) (top:=14) (first:=10)
    Probe1Rank_ok (by decide) (fun t h hp=>index_actual t (by omega) hp) (by decide +kernel) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) (by decide +kernel) hProbe1h37_11_3
theorem hProbe1l37 : layerSum 99999 46 32 6=(-16:ℤ) := single_layer (by decide +kernel) hProbe1x37
end FiroozCount.Lmo5
